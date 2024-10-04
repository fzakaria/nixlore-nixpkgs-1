From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] drm_info: 2.3.0 -> 2.7.0
Date: Fri, 04 Oct 2024 13:56:53 +0000
Message-ID: <346436.patch.67e6b9b9c0a8@nixpkgs.nixlore.dev>
In-Reply-To: <346436@nixpkgs.nixlore.dev>
References: <346436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346436/commits/67e6b9b9c0a86cc38802e689dfcc4c7de63af891
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/drm_info/default.nix | 54 +++++++++++++++------
 1 file changed, 38 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/tools/drm_info/default.nix b/pkgs/development/tools/drm_info/default.nix
index e14437b08b24..c3e8f1e57e8f 100644
--- a/pkgs/development/tools/drm_info/default.nix
+++ b/pkgs/development/tools/drm_info/default.nix
@@ -1,28 +1,50 @@
-{ lib, stdenv, fetchFromGitHub
-, libdrm, json_c, pciutils
-, meson, ninja, pkg-config
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  libdrm,
+  json_c,
+  pciutils,
+  meson,
+  ninja,
+  pkg-config,
+  scdoc,
 }:
 
-stdenv.mkDerivation rec {
+let
+  version = "2.7.0";
+in
+stdenv.mkDerivation {
   pname = "drm_info";
-  version = "2.3.0";
+  inherit version;
 
-  src = fetchFromGitHub {
-    owner = "ascent12";
+  src = fetchFromGitLab {
+    owner = "emersion";
     repo = "drm_info";
-    rev = "v${version}";
-    sha256 = "sha256-UTDYLe3QezPCyG9CIp+O+KX716JDTL9mn+OEjjyTwlg=";
+    domain = "gitlab.freedesktop.org";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-pgYhZtmyhuhxBiiTRdrEp/YsuwrD6KK/ahfO2L3mfM8=";
   };
 
-  nativeBuildInputs = [ meson ninja pkg-config ];
-  buildInputs = [ libdrm json_c pciutils ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
 
-  meta = with lib; {
+  buildInputs = [
+    libdrm
+    json_c
+    pciutils
+    scdoc
+  ];
+
+  meta = {
     description = "Small utility to dump info about DRM devices";
     mainProgram = "drm_info";
-    homepage = "https://github.com/ascent12/drm_info";
-    license = licenses.mit;
-    maintainers = [ ];
-    platforms = platforms.linux;
+    homepage = "https://gitlab.freedesktop.org/emersion/drm_info";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ momeemt ];
+    platforms = lib.platforms.linux;
   };
 }
