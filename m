From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/28] improve descriptions
Date: Fri, 17 May 2024 12:01:32 +0000
Message-ID: <312432.patch.ba6e0f98648c@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432/commits/ba6e0f98648c00cd1eeea9e98dea1f92b3d21078
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 2c7dd059e351..fa5ca1c59458 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -171,7 +171,7 @@ let
       # custom logic.
       ffmpegFlag = default: lib.types.submodule ({ config, name, ... }: {
         options = {
-          enable = lib.mkEnableOption "Whether to enable ${name} support in ffmpeg." // lib.mkOption {
+          enable = lib.mkEnableOption "Whether to enable ${name} support in ffmpeg" // lib.mkOption {
             default = isInVariant config.variant && config.gate;
           };
           packages = lib.mkOption {
@@ -266,7 +266,7 @@ let
             hasDescription = default.description or null != null;
             additionalDescription = lib.optionalString hasDescription ": ${default.description}";
           in
-            "Control ${name} support in ffmpeg${additionalDescription}.";
+            "Control `${name}` support in ffmpeg${additionalDescription}.";
       };
 
       # This is the source of truth for the default set of features activated in ffmpeg
