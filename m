From: "CrackTC" <chenrke369@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] android-studio: add forceWayland
Date: Wed, 09 Oct 2024 13:46:16 +0000
Message-ID: <347494.patch.cfc2bf0488b5@nixpkgs.nixlore.dev>
In-Reply-To: <347494@nixpkgs.nixlore.dev>
References: <347494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347494/commits/cfc2bf0488b5b62a71932225f23b9101bf8e9f89
X-GitHub-Login: CrackTC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/common.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index c4fa27f9042f..28d9f496ae8c 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -67,6 +67,8 @@
 , makeDesktopItem
 , tiling_wm # if we are using a tiling wm, need to set _JAVA_AWT_WM_NONREPARENTING in wrapper
 , androidenv
+
+, forceWayland ? false
 }:
 
 let
@@ -180,7 +182,8 @@ let
 
           # For wayland support
           wayland
-        ]}"
+        ]}" \
+        ${lib.optionalString forceWayland "--add-flags -Dawt.toolkit.name=WLToolkit"}
 
       # AS launches LLDBFrontend with a custom LD_LIBRARY_PATH
       wrapProgram $(find $out -name LLDBFrontend) --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [
