From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] drm_info: move to by-name, adopt, format
Date: Mon, 23 Sep 2024 18:45:58 +0000
Message-ID: <344022.patch.9dcb0c5ddae4@nixpkgs.nixlore.dev>
In-Reply-To: <344022@nixpkgs.nixlore.dev>
References: <344022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344022/commits/9dcb0c5ddae42f90eaff1381b9131f71a462332c
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drm_info/package.nix | 29 +++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/dr/drm_info/package.nix b/pkgs/by-name/dr/drm_info/package.nix
index e14437b08b24..907a408b808b 100644
--- a/pkgs/by-name/dr/drm_info/package.nix
+++ b/pkgs/by-name/dr/drm_info/package.nix
@@ -1,6 +1,13 @@
-{ lib, stdenv, fetchFromGitHub
-, libdrm, json_c, pciutils
-, meson, ninja, pkg-config
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libdrm,
+  json_c,
+  pciutils,
+  meson,
+  ninja,
+  pkg-config,
 }:
 
 stdenv.mkDerivation rec {
@@ -14,15 +21,23 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-UTDYLe3QezPCyG9CIp+O+KX716JDTL9mn+OEjjyTwlg=";
   };
 
-  nativeBuildInputs = [ meson ninja pkg-config ];
-  buildInputs = [ libdrm json_c pciutils ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+  buildInputs = [
+    libdrm
+    json_c
+    pciutils
+  ];
 
   meta = with lib; {
     description = "Small utility to dump info about DRM devices";
     mainProgram = "drm_info";
     homepage = "https://github.com/ascent12/drm_info";
-    license = licenses.mit;
-    maintainers = [ ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kiskae ];
     platforms = platforms.linux;
   };
 }
