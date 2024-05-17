From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plymouth-matrix-theme: cleanup derivation
Date: Fri, 17 May 2024 14:56:34 +0000
Message-ID: <312459.patch.faf799b9d200@nixpkgs.nixlore.dev>
In-Reply-To: <312459@nixpkgs.nixlore.dev>
References: <312459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312459/commits/faf799b9d2000c4d625073d00991fdbd4ddc4427
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add install hooks
* move postPatch to match phases order

* skip a line after version
---
 pkgs/by-name/pl/plymouth-matrix-theme/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plymouth-matrix-theme/package.nix b/pkgs/by-name/pl/plymouth-matrix-theme/package.nix
index 448bc7e91f65..5db5be9c3f46 100644
--- a/pkgs/by-name/pl/plymouth-matrix-theme/package.nix
+++ b/pkgs/by-name/pl/plymouth-matrix-theme/package.nix
@@ -4,9 +4,11 @@
   lib,
   unstableGitUpdater,
 }:
+
 stdenvNoCC.mkDerivation {
   pname = "plymouth-matrix-theme";
   version = "0.1.0-unstable-19-02-2017";
+
   src = fetchFromGitHub {
     owner = "storax";
     repo = "plymouth-matrix-theme";
@@ -14,17 +16,19 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-JmMmpw1By5U6OTaSPnJOZZxrieSnXivMmdt/JPazjpI=";
   };
 
-  dontBuild = true;
-
   postPatch = ''
     # Remove not needed files
     rm README.rst LICENSE Makefile
   '';
 
+  dontBuild = true;
+
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/share/plymouth/themes/matrix
     cp * $out/share/plymouth/themes/matrix
     find $out/share/plymouth/themes/ -name \*.plymouth -exec sed -i "s@\/usr\/@$out\/@" {} \;
+    runHook postInstall
   '';
 
   passthru.updateScript = unstableGitUpdater;
