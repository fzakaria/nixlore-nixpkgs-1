From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alexandria: use cargoRoot instead of sourceRoot to avoid hacks
Date: Wed, 14 May 2025 18:41:20 +0000
Message-ID: <407107.patch.eca64935f24b@nixpkgs.nixlore.dev>
In-Reply-To: <407107@nixpkgs.nixlore.dev>
References: <407107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407107/commits/eca64935f24bdeac849dc6acc10310376ebb5a70
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alexandria/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/al/alexandria/package.nix b/pkgs/by-name/al/alexandria/package.nix
index a97efd139000..345f66c6470a 100644
--- a/pkgs/by-name/al/alexandria/package.nix
+++ b/pkgs/by-name/al/alexandria/package.nix
@@ -27,16 +27,14 @@ rustPlatform.buildRustPackage rec {
     fetchSubmodules = true;
   };
 
-  prePatch = ''
-    chmod +w .. # make sure that /build/source is writeable
-  '';
-
   npmDeps = fetchNpmDeps {
     inherit src;
-    sourceRoot = "${src.name}";
     hash = "sha256-6r9bEY7e1Eef/0/CJ26ITpFJcCVUEKLrFx+TNEomLPE=";
   };
 
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = "src-tauri";
+
   useFetchCargoVendor = true;
   cargoHash = "sha256-VX/G4dF9DhlGfifp4xf9xkXli7BHFtKY2+HaMHqqPiA=";
 
@@ -61,12 +59,6 @@ rustPlatform.buildRustPackage rec {
     libappindicator-gtk3
   ];
 
-  npmRoot = "..";
-
-  sourceRoot = "${src.name}/src-tauri";
-
-  buildAndTestDir = ".";
-
   meta = {
     homepage = "https://github.com/btpf/Alexandria";
     changelog = "https://github.com/btpf/Alexandria/releases/tag/v${version}";
