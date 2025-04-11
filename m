From: "Alexandru Tocar" <at@myquiet.place>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] creek: add update script
Date: Fri, 11 Apr 2025 21:48:04 +0000
Message-ID: <398022.patch.2d399f3cae5a@nixpkgs.nixlore.dev>
In-Reply-To: <398022@nixpkgs.nixlore.dev>
References: <398022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398022/commits/2d399f3cae5ad4933e2a32b1c8ae8e4c0d30b021
X-GitHub-Login: alexandrutocar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/creek/package.nix |  2 ++
 pkgs/by-name/cr/creek/update.sh   | 13 +++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100755 pkgs/by-name/cr/creek/update.sh

diff --git a/pkgs/by-name/cr/creek/package.nix b/pkgs/by-name/cr/creek/package.nix
index 5eb2069a21ad..710c8dc2e1e8 100644
--- a/pkgs/by-name/cr/creek/package.nix
+++ b/pkgs/by-name/cr/creek/package.nix
@@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
     "${finalAttrs.deps}"
   ];
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     homepage = "https://git.8pit.net/creek";
     description = "Malleable and minimalist status bar for the River compositor";
diff --git a/pkgs/by-name/cr/creek/update.sh b/pkgs/by-name/cr/creek/update.sh
new file mode 100755
index 000000000000..a346ab54c950
--- /dev/null
+++ b/pkgs/by-name/cr/creek/update.sh
@@ -0,0 +1,13 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash common-updater-scripts gnused nixfmt-rfc-style
+
+latest_tag=$(list-git-tags --url=https://github.com/nmeum/creek | sed 's/^v//' | tail -n 1)
+
+update-source-version creek "$latest_tag"
+
+wget "https://raw.githubusercontent.com/nmeum/creek/v${latest_tag}/build.zig.zon"
+nix --extra-experimental-features 'nix-command flakes' run github:nix-community/zon2nix# -- build.zig.zon >pkgs/by-name/cr/creek/build.zig.zon.nix
+
+nixfmt pkgs/by-name/cr/creek/build.zig.zon.nix
+
+rm -rf build.zig.zon
