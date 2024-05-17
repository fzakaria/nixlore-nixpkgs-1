From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/28] move variant description to option description
Date: Fri, 17 May 2024 12:01:16 +0000
Message-ID: <312432.patch.fc770c58d4ae@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432/commits/fc770c58d4ae71fedd2df3179215394f4f6ba4ec
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 14 --------------
 pkgs/development/libraries/ffmpeg/options.nix | 19 +++++++++++++++++++
 2 files changed, 19 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index c60913eb7bc5..d9afa9d8d7e2 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -11,22 +11,8 @@
   }
 
 , ffmpegVariant ? "small" # Decides which dependencies are enabled by default
-
-  # Build with headless deps; excludes dependencies that are only necessary for
-  # GUI applications. To be used for purposes that don't generally need such
-  # components and i.e. only depend on libav
 , withHeadlessDeps ? ffmpegVariant == "headless" || withSmallDeps
-
-  # Dependencies a user might customarily expect from a regular ffmpeg build.
-  # /All/ packages that depend on ffmpeg and some of its feaures should depend
-  # on the small variant. Small means the minimal set of features that satisfies
-  # all dependants in Nixpkgs
 , withSmallDeps ? ffmpegVariant == "small" || withFullDeps
-
-  # Everything enabled; only guarded behind platform exclusivity or brokeness.
-  # If you need to depend on ffmpeg-full because ffmpeg is missing some feature
-  # your package needs, you should enable that feature in regular ffmpeg
-  # instead.
 , withFullDeps ? ffmpegVariant == "full"
 
 , fetchgit
diff --git a/pkgs/development/libraries/ffmpeg/options.nix b/pkgs/development/libraries/ffmpeg/options.nix
index bdcd7835d9d7..07a46d5c3bf0 100644
--- a/pkgs/development/libraries/ffmpeg/options.nix
+++ b/pkgs/development/libraries/ffmpeg/options.nix
@@ -40,6 +40,25 @@ let
       variant = lib.mkOption {
         type = lib.types.enum [ "headless" "small" "full" ];
         default = "headless";
+        description = ''
+          Which variant this feature should be enabled in.
+
+          Headless: Build with dependency set that is necessary for headless
+          operation; excludes dependencies that are only necessary for GUI
+          applications. Intended for purposes that don't generally need such
+          components and i.e. only depend on libav and for bootstrapping.
+
+          Small: Dependencies a user might customarily expect from a regular
+          ffmpeg build. /All/ packages that depend on ffmpeg and some of its
+          feaures should depend on the small variant. Small means the minimal
+          set of features that satisfies all dependants in Nixpkgs
+
+          Full: All dependencies enabled; only guarded behind platform
+          exclusivity, brokeness or extreme closure sizes that make more sense
+          in a specific ffmpeg variant. If you need to depend on ffmpeg-full
+          because ffmpeg is missing some feature your package needs, you should
+          enable that feature in regular ffmpeg instead.
+        '';
       };
 
       gate = lib.mkOption {
