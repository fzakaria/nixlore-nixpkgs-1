From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] yabai: switch to apple-sdk_15
Date: Thu, 31 Oct 2024 14:37:10 +0000
Message-ID: <352621.patch.88eb0fcca4d4@nixpkgs.nixlore.dev>
In-Reply-To: <352621@nixpkgs.nixlore.dev>
References: <352621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352621/commits/88eb0fcca4d46cb4f2211394b213d6175add582e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream uses __builtin._available checks for sdk features. We can
leverage the newer sdk to make sure we keep up with new features as they
are added since they are careful with version checks.
---
 pkgs/by-name/ya/yabai/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ya/yabai/package.nix b/pkgs/by-name/ya/yabai/package.nix
index 5b3fab50ad70..8d2375576b46 100644
--- a/pkgs/by-name/ya/yabai/package.nix
+++ b/pkgs/by-name/ya/yabai/package.nix
@@ -11,7 +11,7 @@
   jq,
   xxd,
   yabai,
-  apple-sdk_11,
+  apple-sdk_15,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "yabai";
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isx86_64 [
-    apple-sdk_11
+    apple-sdk_15
   ];
 
   dontConfigure = true;
@@ -58,15 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
         # aarch64 code is compiled on all targets, which causes our Apple SDK headers to error out.
         # Since multilib doesn't work on darwin i dont know of a better way of handling this.
         substituteInPlace makefile \
-        --replace "-arch arm64e" "" \
-        --replace "-arch arm64" "" \
-        --replace "clang" "${stdenv.cc.targetPrefix}clang"
-
-        # `NSScreen::safeAreaInsets` is only available on macOS 12.0 and above, which frameworks aren't packaged.
-        # When a lower OS version is detected upstream just returns 0, so we can hardcode that at compile time.
-        # https://github.com/koekeishiya/yabai/blob/v4.0.2/src/workspace.m#L109
-        substituteInPlace src/workspace.m \
-        --replace 'return screen.safeAreaInsets.top;' 'return 0;'
+        --replace-fail "-arch arm64e" "" \
+        --replace-fail "-arch arm64" "" \
+        --replace-fail "clang" "${stdenv.cc.targetPrefix}clang"
       '';
 
   passthru = {
