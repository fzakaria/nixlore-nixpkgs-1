From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/28] cleanup
Date: Fri, 17 May 2024 12:01:15 +0000
Message-ID: <312432.patch.39606cc5ca24@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432/commits/39606cc5ca24f79e6c744708ca87b984b314bf37
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/options.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/options.nix b/pkgs/development/libraries/ffmpeg/options.nix
index 323e45552469..bdcd7835d9d7 100644
--- a/pkgs/development/libraries/ffmpeg/options.nix
+++ b/pkgs/development/libraries/ffmpeg/options.nix
@@ -40,12 +40,8 @@ let
       variant = lib.mkOption {
         type = lib.types.enum [ "headless" "small" "full" ];
         default = "headless";
-        # description = policy here
       };
 
-      # TODO how to handle this better?
-      # Could you make use of priorities here?
-      # Use config = ?
       gate = lib.mkOption {
         default = true;
         description = ''
@@ -564,10 +560,5 @@ in
   options = {
     features = lib.mapAttrs mkFfmpegOption (featureOptions (config.features // { gpl = true; gplv3 = true; unfree = false; })); # TODO
     foo = lib.mkOption { default = isInVariant "full"; };
-
   };
-
-  # config = {
-  #   features.tensorflow.gate = true;
-  # };
 }
