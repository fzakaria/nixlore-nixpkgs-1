From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/28] small improvements
Date: Fri, 17 May 2024 12:01:19 +0000
Message-ID: <312432.patch.42ae1cd4c17d@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432/commits/42ae1cd4c17d400f553bb649fc36b3a538231632
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/options.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/options.nix b/pkgs/development/libraries/ffmpeg/options.nix
index 8192065f341e..4c06e2d73174 100644
--- a/pkgs/development/libraries/ffmpeg/options.nix
+++ b/pkgs/development/libraries/ffmpeg/options.nix
@@ -11,17 +11,19 @@
 
 
 let
-  isInVariant = v:
+  # Checks whether the given variant of the flag is contained in the currently
+  # active variant. full ⊃ small ⊃ headless
+  isInVariant = flagVariant:
     let
-      checks = rec {
+      checks = {
         full = variant == variants.full;
-        small = variant == variants.small || full;
-        headless = variant == variants.headless || small;
+        small = variant == variants.small || checks.full;
+        headless = variant == variants.headless || checks.small;
       };
-    in checks.${v} or false;
+    in checks.${flagVariant} or false;
   ffmpegFlag = lib.types.submodule ({ config, name, ... }: {
     options = {
-      enable = lib.mkEnableOption "Whether to enable this feature." // lib.mkOption {
+      enable = lib.mkEnableOption "Whether to enable ${name} support in ffmpeg." // lib.mkOption {
         # TODO this works but doesn't allow for convenient overrides yet. You
         # can easily override enable = true but it will still be gated behind
         # the variant check.
@@ -30,7 +32,7 @@ let
       packages = lib.mkOption {
         type = with lib.types; attrsOf package;
         default = { };
-        description = "The dependencies required to enable this feature.";
+        description = "The dependencies required to enable ${name} support.";
       };
       version = lib.mkOption {
         type = lib.types.str;
@@ -106,7 +108,7 @@ let
         additionalDescription = ": ${default.description}.";
         hasDescription = default.description or null != null;
       in
-        "Whether to enable ${name} in ffmpeg"
+        "Control ${name} support in ffmpeg"
         + (if hasDescription then additionalDescription else ".");
   };
 
