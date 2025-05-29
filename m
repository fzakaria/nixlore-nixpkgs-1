From: "Tawsif Hossain Shafi" <thshafi170@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] update `postPatch` and remove `bash` from `nativeBuildInputs`
Date: Thu, 29 May 2025 09:35:22 +0000
Message-ID: <412027.patch.9e862097f663@nixpkgs.nixlore.dev>
In-Reply-To: <412027@nixpkgs.nixlore.dev>
References: <412027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412027/commits/9e862097f663aede6e9172d11f1afa54ddcee9be
X-GitHub-Login: Tenshou170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waydroid-helper/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
index 0656bae80357..42dd8bda565a 100644
--- a/pkgs/by-name/wa/waydroid-helper/package.nix
+++ b/pkgs/by-name/wa/waydroid-helper/package.nix
@@ -42,8 +42,6 @@ python3Packages.buildPythonApplication rec {
     # com.jaoushingan.WaydroidHelper.desktop: component-name-missing, description-first-para-too-short
     # url-homepage-missing, desktop-app-launchable-omitted, content-rating-missing, developer-info-missing
     sed -i '/test(/{N;/Validate appstream file/!b;:a;N;/)/!ba;d}' data/meson.build
-    substituteInPlace waydroid_helper/waydroid-cli.in \
-      --replace-fail "/bin/bash" "${bash}/bin/bash"
   '';
 
   nativeBuildInputs = [
@@ -55,7 +53,6 @@ python3Packages.buildPythonApplication rec {
     pkg-config
     wrapGAppsHook4
     desktop-file-utils
-    bash
     gobject-introspection
   ];
 
