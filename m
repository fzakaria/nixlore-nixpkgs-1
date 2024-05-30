From: "0x61nas" <anas.elgarhy.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] markuplinkchecker: init at 0.17.0
Date: Thu, 30 May 2024 15:46:00 +0000
Message-ID: <315928.patch.1f5557e2df92@nixpkgs.nixlore.dev>
In-Reply-To: <315928@nixpkgs.nixlore.dev>
References: <315928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315928/commits/1f5557e2df92de8ffdc4eba82e18ddacefc81c6f
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/markuplinkchecker/package.nix | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ma/markuplinkchecker/package.nix

diff --git a/pkgs/by-name/ma/markuplinkchecker/package.nix b/pkgs/by-name/ma/markuplinkchecker/package.nix
new file mode 100644
index 000000000000..a3aa0d4fc59f
--- /dev/null
+++ b/pkgs/by-name/ma/markuplinkchecker/package.nix
@@ -0,0 +1,38 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+, openssl
+, perl
+, stdenv
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "markuplinkchecker";
+  version = "0.17.0";
+
+  src = fetchFromGitHub {
+    owner = "becheran";
+    repo = "mlc";
+    rev = "v${version}";
+    hash = "sha256-vRsL3t/uauAWMCXgJXQ5ICgNtLpa8Dzq/gyjFlKgfqw=";
+  };
+
+  cargoHash = "sha256-nlHNhO9g4Oa878Tl6/Qe1yQeZR6c/fEzY4LilVpMSk0=";
+
+  nativeBuildInputs = [ perl ];
+
+  buildInputs = [ openssl ];
+
+  doCheck = false; # because it requires an internet connection
+
+  meta = {
+    description = "Check for broken links in markup files";
+    homepage = "https://github.com/becheran/mlc";
+    changelog = "https://github.com/becheran/mlc/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "mlc";
+    maintainers = with lib.maintainers; [ anas ];
+    platforms = with lib.platforms; unix ++ windows;
+    broken = stdenv.isDarwin; # needing some apple_sdk packages
+  };
+}
