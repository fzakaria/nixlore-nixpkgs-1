From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] drm_info: 2.3.0 -> 2.7.0
Date: Mon, 23 Sep 2024 18:45:59 +0000
Message-ID: <344022.patch.54dcafdd3115@nixpkgs.nixlore.dev>
In-Reply-To: <344022@nixpkgs.nixlore.dev>
References: <344022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344022/commits/54dcafdd31156931b09e37765444410bc7e46a20
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drm_info/package.nix | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/dr/drm_info/package.nix b/pkgs/by-name/dr/drm_info/package.nix
index 907a408b808b..b1b68fff4cf0 100644
--- a/pkgs/by-name/dr/drm_info/package.nix
+++ b/pkgs/by-name/dr/drm_info/package.nix
@@ -1,43 +1,52 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromGitLab,
   libdrm,
   json_c,
   pciutils,
   meson,
   ninja,
   pkg-config,
+  scdoc,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "drm_info";
-  version = "2.3.0";
+  version = "2.7.0";
 
-  src = fetchFromGitHub {
-    owner = "ascent12";
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "emersion";
     repo = "drm_info";
-    rev = "v${version}";
-    sha256 = "sha256-UTDYLe3QezPCyG9CIp+O+KX716JDTL9mn+OEjjyTwlg=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-pgYhZtmyhuhxBiiTRdrEp/YsuwrD6KK/ahfO2L3mfM8=";
   };
 
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
+    scdoc
   ];
+
   buildInputs = [
     libdrm
     json_c
     pciutils
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Small utility to dump info about DRM devices";
     mainProgram = "drm_info";
-    homepage = "https://github.com/ascent12/drm_info";
+    homepage = "https://gitlab.freedesktop.org/emersion/drm_info";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ kiskae ];
     platforms = platforms.linux;
   };
-}
+})
