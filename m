From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_juce:_7.0.11_=E2=86=92_8.0.3?=
Date: Sun, 17 Nov 2024 17:27:37 +0000
Message-ID: <356771.patch.390bad7e66a1@nixpkgs.nixlore.dev>
In-Reply-To: <356771@nixpkgs.nixlore.dev>
References: <356771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356771/commits/390bad7e66a15ccd40eae12c9691944540b1695b
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/juce-framework/JUCE/compare/7.0.11...8.0.3
---
 pkgs/development/misc/juce/default.nix | 48 ++++++++++++++++++--------
 1 file changed, 34 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
index 3226da00d1ef..32ea30afd60d 100644
--- a/pkgs/development/misc/juce/default.nix
+++ b/pkgs/development/misc/juce/default.nix
@@ -15,19 +15,31 @@
   curl,
   libglvnd,
   webkitgtk_4_0,
-  pcre,
-  darwin,
+  pcre2,
+  libsysprof-capture,
+  util-linuxMinimal,
+  libselinux,
+  libsepol,
+  libthai,
+  libdatrie,
+  libXdmcp,
+  lerc,
+  libxkbcommon,
+  libepoxy,
+  libXtst,
+  sqlite,
+  fontconfig,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "juce";
-  version = "7.0.11";
+  version = "8.0.3";
 
   src = fetchFromGitHub {
     owner = "juce-framework";
     repo = "juce";
     rev = finalAttrs.version;
-    hash = "sha256-XFC+MYxUE3NatM2oYykiPJtiQLy33JD64VZFfZS2Tas=";
+    hash = "sha256-faD1iI9cQ2v3YisbMDtk2lRELR7eDTz3JP0K0p1vmEU=";
   };
 
   patches = [
@@ -49,28 +61,36 @@ stdenv.mkDerivation (finalAttrs: {
       freetype # libfreetype.so
       curl # libcurl.so
       (lib.getLib stdenv.cc.cc) # libstdc++.so libgcc_s.so
-      pcre # libpcre2.pc
+      pcre2 # libpcre2.pc
+      libsysprof-capture
+      libthai
+      libdatrie
+      lerc
+      libepoxy
+      sqlite
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       alsa-lib # libasound.so
       libglvnd # libGL.so
       webkitgtk_4_0 # webkit2gtk-4.0
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.apple_sdk.frameworks.Cocoa
-      darwin.apple_sdk.frameworks.MetalKit
-      darwin.apple_sdk.frameworks.WebKit
+      util-linuxMinimal
+      libselinux
+      libsepol
+      libXdmcp
+      libxkbcommon
+      libXtst
     ];
 
+  propagatedBuildInputs = [ fontconfig ];
+
   meta = with lib; {
     description = "Cross-platform C++ application framework";
     mainProgram = "juceaide";
-    longDescription = "JUCE is an open-source cross-platform C++ application framework for desktop and mobile applications, including VST, VST3, AU, AUv3, RTAS and AAX audio plug-ins";
-    homepage = "https://github.com/juce-framework/JUCE";
+    longDescription = "Open-source cross-platform C++ application framework for creating desktop and mobile applications, including VST, VST3, AU, AUv3, AAX and LV2 audio plug-ins";
+    homepage = "https://juce.com/";
     changelog = "https://github.com/juce-framework/JUCE/blob/${finalAttrs.version}/CHANGE_LIST.md";
     license = with licenses; [
-      isc
-      gpl3Plus
+      agpl3Only # Or alternatively the JUCE license, but that would not be included in nixpkgs then
     ];
     maintainers = with maintainers; [ kashw2 ];
     platforms = platforms.all;
