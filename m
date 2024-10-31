From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] yabai: modernize
Date: Thu, 31 Oct 2024 14:37:12 +0000
Message-ID: <352621.patch.550d4a2af43d@nixpkgs.nixlore.dev>
In-Reply-To: <352621@nixpkgs.nixlore.dev>
References: <352621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352621/commits/550d4a2af43d74f0fded665f01f3b4651af835d7
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yabai/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/ya/yabai/package.nix b/pkgs/by-name/ya/yabai/package.nix
index c2386ab526d7..89b6f4fe197c 100644
--- a/pkgs/by-name/ya/yabai/package.nix
+++ b/pkgs/by-name/ya/yabai/package.nix
@@ -20,11 +20,6 @@ stdenv.mkDerivation (finalAttrs: {
     finalAttrs.passthru.sources.${stdenv.hostPlatform.system}
       or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
-  env = {
-    # silence service.h error
-    NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
-  };
-
   nativeBuildInputs =
     [ installShellFiles ]
     ++ lib.optionals stdenv.hostPlatform.isx86_64 [
@@ -58,8 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
         # Since multilib doesn't work on darwin i dont know of a better way of handling this.
         substituteInPlace makefile \
         --replace-fail "-arch arm64e" "" \
-        --replace-fail "-arch arm64" "" \
-        --replace-fail "clang" "${stdenv.cc.targetPrefix}clang"
+        --replace-fail "-arch arm64" ""
       '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
