From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdal: add pname suffix when builing minimal version
Date: Mon, 10 Jun 2024 14:43:31 +0000
Message-ID: <318820.patch.52b72064ff5d@nixpkgs.nixlore.dev>
In-Reply-To: <318820@nixpkgs.nixlore.dev>
References: <318820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318820/commits/52b72064ff5d19259ac9023d7416ca39f184f031
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index b059620536c6..e7a999488827 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -79,7 +79,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "gdal";
+  pname = "gdal" + lib.optionalString useMinimalFeatures "-minimal";
   version = "3.8.5";
 
   src = fetchFromGitHub {
