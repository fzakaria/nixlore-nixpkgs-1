From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prr: init at 0.11.0
Date: Mon, 11 Dec 2023 16:19:43 +0000
Message-ID: <273588.patch.9fbe838fae56@nixpkgs.nixlore.dev>
In-Reply-To: <273588@nixpkgs.nixlore.dev>
References: <273588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273588/commits/9fbe838fae56573d9cb134b6d7b0b3bcb1316fd2
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/pr/prr/package.nix | 47 +++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/pr/prr/package.nix

diff --git a/pkgs/by-name/pr/prr/package.nix b/pkgs/by-name/pr/prr/package.nix
new file mode 100644
index 000000000000..604f2bd34d2e
--- /dev/null
+++ b/pkgs/by-name/pr/prr/package.nix
@@ -0,0 +1,47 @@
+{ lib
+, stdenv
+, darwin
+, rustPlatform
+, fetchFromGitHub
+, openssl
+, pkg-config
+, prr
+, testers
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "prr";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "danobi";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-mPFnMoYlOU0oJcasrCEHO+Ze1YuwJ0ap7+p2Fs75pcY=";
+  };
+
+  buildInputs = [
+    openssl
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.SystemConfiguration
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  cargoHash = "sha256-HDNJ17SB9XdqDAAmEBJz/P52/QJcuV6sVsgxBVWKIRg=";
+
+  passthru.tests.version = testers.testVersion {
+    package = prr;
+  };
+
+  meta = with lib; {
+    description = "Mailing-list style code reviews for GitHub";
+    homepage = "https://github.com/danobi/prr";
+    changelog = "https://github.com/danobi/${pname}/releases/tag/v${version}";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ christoph-heiss ];
+    mainProgram = "prr";
+    platforms = platforms.all;
+  };
+}
