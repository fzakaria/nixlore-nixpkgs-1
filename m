From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/28] merge ffmpegFlags with default values
Date: Fri, 17 May 2024 12:01:30 +0000
Message-ID: <312432.patch.a0a07accfecb@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432/commits/a0a07accfecb759f28ce94a2b16dd631f25f55f5
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index e1bbc02227a8..3971ddc95419 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -169,7 +169,7 @@ let
       # be set to enable the feature. It also offers easy controls to
       # enable/disable features by default depending on the variant, version and
       # custom logic.
-      ffmpegFlag = lib.types.submodule ({ config, name, ... }: {
+      ffmpegFlag = default: lib.types.submodule ({ config, name, ... }: {
         options = {
           enable = lib.mkEnableOption "Whether to enable ${name} support in ffmpeg." // lib.mkOption {
             default = isInVariant config.variant && config.gate;
@@ -250,11 +250,16 @@ let
             '';
           };
         };
+
+        # Default is passed as the submodule's config in order to merge with
+        # user-supplied values rather than being overridden entirely.
+        # https://github.com/NixOS/nixpkgs/pull/312432#discussion_r1759740858
+        config = default;
       });
 
       mkFfmpegOption = name: default: lib.mkOption {
-        type = ffmpegFlag;
-        inherit default; # Detailed defaults are implemented in the ffmpegFlag type
+        type = ffmpegFlag default;
+        default = { };
         description =
           let
             hasDescription = default.description or null != null;
