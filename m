From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fjo: init at 0.3.5
Date: Wed, 31 Jan 2024 10:39:24 +0000
Message-ID: <285250.patch.dfb2be18eda3@nixpkgs.nixlore.dev>
In-Reply-To: <285250@nixpkgs.nixlore.dev>
References: <285250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285250/commits/dfb2be18eda398ea8d9f5ee53a0f4bf5053afefb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CLI Tool for Codeberg similar to gh and glab

https://codeberg.org/VoiDD/fjo
---
 pkgs/by-name/fj/fjo/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/fj/fjo/package.nix

diff --git a/pkgs/by-name/fj/fjo/package.nix b/pkgs/by-name/fj/fjo/package.nix
new file mode 100644
index 000000000000..d451f8342671
--- /dev/null
+++ b/pkgs/by-name/fj/fjo/package.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchFromGitea, rustPlatform, openssl, pkg-config }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "fjo";
+  version = "0.3.5";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "VoiDD";
+    repo = "fjo";
+    rev = "v${version}";
+    hash = "sha256-KjH78yqfZoN24TBYyFZuxf7z9poRov0uFYQ8+eq9p/o=";
+  };
+
+  cargoHash = "sha256-2G/TdajAqKiSoTL5FnukfS/eHkTNaGOj9EFpKsdb02k=";
+
+  buildInputs = [ openssl ];
+  nativeBuildInputs = [ pkg-config ];
+
+  meta = {
+    description = "CLI Tool for Codeberg similar to gh and glab";
+    homepage = "https://codeberg.org/VoiDD/fjo";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "berg";
+    maintainers = with lib.maintainers; [ ehmry ];
+    broken = stdenv.isDarwin;
+  };
+}
