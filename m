From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cnsprcy: fix updateScript
Date: Mon, 07 Apr 2025 23:11:54 +0000
Message-ID: <396938.patch.04e44c5dc233@nixpkgs.nixlore.dev>
In-Reply-To: <396938@nixpkgs.nixlore.dev>
References: <396938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396938/commits/04e44c5dc23338994c64a508e32fd7dda9f8cbcc
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cn/cnsprcy/package.nix | 4 +---
 pkgs/by-name/cn/cnsprcy/update.sh   | 7 +++++++
 2 files changed, 8 insertions(+), 3 deletions(-)
 create mode 100755 pkgs/by-name/cn/cnsprcy/update.sh

diff --git a/pkgs/by-name/cn/cnsprcy/package.nix b/pkgs/by-name/cn/cnsprcy/package.nix
index 2c3ac68857c0..f764b4b162df 100644
--- a/pkgs/by-name/cn/cnsprcy/package.nix
+++ b/pkgs/by-name/cn/cnsprcy/package.nix
@@ -22,9 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-8hNuF5tD1PwdIJB0q3wxDOGDcppo0ac+zol3AHWGv0s=";
 
-  passthru.updateScript = lib.mkUpdateScript {
-    extraFetchers = [ fetchFromSourcehut ];
-  };
+  passthru.updateScript = ./update.sh;
 
   RUSTC_BOOTSTRAP = true;
   buildInputs = [ sqlite ];
diff --git a/pkgs/by-name/cn/cnsprcy/update.sh b/pkgs/by-name/cn/cnsprcy/update.sh
new file mode 100755
index 000000000000..c6ab5fe5ba46
--- /dev/null
+++ b/pkgs/by-name/cn/cnsprcy/update.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update common-updater-scripts gnused
+
+set -euo pipefail
+
+version=$(list-git-tags --url="https://git.sr.ht/~xaos/cnsprcy" | sed -En 's/^cnspr\/v(.*)/\1/p' | tail -1)
+nix-update cnsprcy --version="$version"
