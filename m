From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_pop-wallpapers:_1.0.5_=E2=86=92_1.0.5-unstable-2025?= =?utf-8?q?-06-24?=
Date: Wed, 25 Jun 2025 20:43:26 +0000
Message-ID: <420032.patch.fa3add115e3c@nixpkgs.nixlore.dev>
In-Reply-To: <420032@nixpkgs.nixlore.dev>
References: <420032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420032/commits/fa3add115e3c9fa66ca87992293eb68505f3f7dd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eed41b0b20d40a63bf65103916bc7b875a851c5a)
---
 pkgs/by-name/po/pop-wallpapers/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/po/pop-wallpapers/package.nix b/pkgs/by-name/po/pop-wallpapers/package.nix
index 86006fd80d92..fc64a66c6ca6 100644
--- a/pkgs/by-name/po/pop-wallpapers/package.nix
+++ b/pkgs/by-name/po/pop-wallpapers/package.nix
@@ -8,21 +8,18 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "pop-wallpapers";
-  version = "1.0.5";
+  version = "1.0.5-unstable-2025-06-24";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "wallpapers";
-    rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-JST5Rt4Ec1lRu62PUt98S2G1vKthAyOSpyCpuCnkGmw=";
+    rev = "20a9fdd1ed86aadfbbfcd55dc3d2d9eb8ae28e15";
+    hash = "sha256-GUXxy+zRdBCsvWW9ytJZUHSw6rGc3uNTjNIsiK3l+zA=";
   };
 
-  # 1. Future-proofs calls to imagemagick's convert feature
-  # 2. Replace hard-coded /usr path to build-system `datadir`
+  # Future-proofs calls to imagemagick's convert feature
   postPatch = ''
-    substituteInPlace Makefile \
-        --replace-fail "convert" "magick" \
-        --replace-fail "/usr/share" "\$(datadir)"
+    substituteInPlace Makefile --replace-fail "convert" "magick"
   '';
 
   nativeBuildInputs = [ imagemagick ];
@@ -31,7 +28,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
     description = "Wallpapers for Pop!_OS";
