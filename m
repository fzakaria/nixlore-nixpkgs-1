From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nvidia-vaapi-driver: some cleanup
Date: Wed, 28 May 2025 20:09:56 +0000
Message-ID: <411869.patch.59038e407135@nixpkgs.nixlore.dev>
In-Reply-To: <411869@nixpkgs.nixlore.dev>
References: <411869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411869/commits/59038e4071359611d719937106c4ec5a9c0bab6b
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nv/nvidia-vaapi-driver/package.nix        | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/nv/nvidia-vaapi-driver/package.nix b/pkgs/by-name/nv/nvidia-vaapi-driver/package.nix
index 89eee7dbf8d5..e5a0f2d5c23b 100644
--- a/pkgs/by-name/nv/nvidia-vaapi-driver/package.nix
+++ b/pkgs/by-name/nv/nvidia-vaapi-driver/package.nix
@@ -1,26 +1,26 @@
 {
+  lib,
   stdenv,
   fetchFromGitHub,
-  lib,
   meson,
   ninja,
   pkg-config,
+  autoAddDriverRunpath,
   libdrm,
   libGL,
   gst_all_1,
   nv-codec-headers-11,
   libva,
-  addDriverRunpath,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "nvidia-vaapi-driver";
   version = "0.0.13";
 
   src = fetchFromGitHub {
     owner = "elFarto";
-    repo = pname;
-    rev = "v${version}";
+    repo = finalAttrs.pname;
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-KeOg9VvPTqIo0qB+dcU915yTztvFxo1jJcHHpsmMmfk=";
   };
 
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    addDriverRunpath
+    autoAddDriverRunpath
   ];
 
   buildInputs = [
@@ -44,15 +44,11 @@ stdenv.mkDerivation rec {
     libva
   ];
 
-  postFixup = ''
-    addDriverRunpath "$out/lib/dri/nvidia_drv_video.so"
-  '';
-
   meta = with lib; {
     homepage = "https://github.com/elFarto/nvidia-vaapi-driver";
     description = "VA-API implemention using NVIDIA's NVDEC";
-    changelog = "https://github.com/elFarto/nvidia-vaapi-driver/releases/tag/v${version}";
+    changelog = "https://github.com/elFarto/nvidia-vaapi-driver/releases/tag/v${finalAttrs.version}";
     license = licenses.mit;
     maintainers = with maintainers; [ nickcao ];
   };
-}
+})
