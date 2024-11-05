From: "TakWolf" <takwolf@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ark-pixel-font: 2024.05.12 -> 2025.01.06
Date: Tue, 05 Nov 2024 03:10:39 +0000
Message-ID: <353750.patch.2444d664c58e@nixpkgs.nixlore.dev>
In-Reply-To: <353750@nixpkgs.nixlore.dev>
References: <353750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353750/commits/2444d664c58ec2489ee17c6a708e89fd9fd329e3
X-GitHub-Login: TakWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ar/ark-pixel-font/limit-builds.patch      | 34 --------------
 pkgs/by-name/ar/ark-pixel-font/package.nix    | 47 +++++++------------
 .../python-modules/bdffont/default.nix        |  2 -
 .../character-encoding-utils/default.nix      |  2 -
 .../python-modules/pcffont/default.nix        |  2 -
 .../pixel-font-builder/default.nix            |  2 -
 .../python-modules/unidata-blocks/default.nix |  6 +--
 7 files changed, 19 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/by-name/ar/ark-pixel-font/limit-builds.patch

diff --git a/pkgs/by-name/ar/ark-pixel-font/limit-builds.patch b/pkgs/by-name/ar/ark-pixel-font/limit-builds.patch
deleted file mode 100644
index c63798e071c9..000000000000
--- a/pkgs/by-name/ar/ark-pixel-font/limit-builds.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-diff --git a/build.py b/build.py
-index 48bc757d..88b9ed9b 100644
---- a/build.py
-+++ b/build.py
-@@ -1,6 +1,5 @@
- from scripts import configs
- from scripts.configs import path_define
--from scripts.services import publish_service, info_service, template_service, image_service
- from scripts.services.font_service import DesignContext, FontContext
- from scripts.utils import fs_util
- 
-@@ -21,21 +20,6 @@ def main():
-             font_context.make_pcf()
-             font_context.make_otc()
-             font_context.make_ttc()
--            publish_service.make_release_zips(font_config, width_mode)
--            info_service.make_info_file(design_context, width_mode)
--            info_service.make_alphabet_txt_file(design_context, width_mode)
--            template_service.make_alphabet_html_file(design_context, width_mode)
--        template_service.make_demo_html_file(design_context)
--        image_service.make_preview_image_file(font_config)
--    template_service.make_index_html_file()
--    template_service.make_playground_html_file()
--    image_service.make_readme_banner()
--    image_service.make_github_banner()
--    image_service.make_itch_io_banner()
--    image_service.make_itch_io_background()
--    image_service.make_itch_io_cover()
--    image_service.make_afdian_cover()
--
- 
- if __name__ == '__main__':
-     main()
-
diff --git a/pkgs/by-name/ar/ark-pixel-font/package.nix b/pkgs/by-name/ar/ark-pixel-font/package.nix
index 7d0313f9f23e..bd45f2c437a4 100644
--- a/pkgs/by-name/ar/ark-pixel-font/package.nix
+++ b/pkgs/by-name/ar/ark-pixel-font/package.nix
@@ -3,22 +3,11 @@
   python312Packages,
   fetchFromGitHub,
   nix-update-script,
-  fetchPypi,
 }:
 
-let
-  pixel-font-builder-compat = python312Packages.pixel-font-builder.overrideAttrs rec {
-    version = "0.0.26";
-    src = fetchPypi {
-      inherit version;
-      pname = "pixel_font_builder";
-      hash = "sha256-bgs2FbOA5tcUXe5+KuVztWGAv5yFxQNBaiZMeZ+ic+8=";
-    };
-  };
-in
 python312Packages.buildPythonPackage rec {
   pname = "ark-pixel-font";
-  version = "2024.05.12";
+  version = "2025.01.06";
 
   src = fetchFromGitHub {
     owner = "TakWolf";
@@ -30,25 +19,22 @@ python312Packages.buildPythonPackage rec {
   format = "other";
 
   nativeBuildInputs = with python312Packages; [
-    pixel-font-builder-compat
+    pixel-font-builder
+    pixel-font-knife
     unidata-blocks
     character-encoding-utils
-    pypng
+    pyyaml
     pillow
     beautifulsoup4
     jinja2
-    gitpython
+    loguru
+    cyclopts
   ];
 
-  # By default build.py builds a LOT of extraneous artifacts we don't need.
-  patches = [ ./limit-builds.patch ];
-
   buildPhase = ''
     runHook preBuild
 
-    # Too much debug output would break Hydra, so this jankness has to be here for it to build at all.
-    # I wish there's a builtin way to set the log level without modifying the script itself...
-    python3 build.py 2>&1 >/dev/null | grep -E '^(INFO|WARN|ERROR)'
+    python -m tools.cli --cleanup --font-formats otf pcf
 
     runHook postBuild
   '';
@@ -56,13 +42,13 @@ python312Packages.buildPythonPackage rec {
   installPhase = ''
     runHook preInstall
 
-    install -Dm444 build/outputs/*.bdf -t $out/share/fonts/bdf
     install -Dm444 build/outputs/*.otf -t $out/share/fonts/opentype
-    install -Dm444 build/outputs/*.ttf -t $out/share/fonts/truetype
-    install -Dm444 build/outputs/*.woff2 -t $out/share/fonts/woff2
+    # install -Dm444 build/outputs/*.ttf -t $out/share/fonts/truetype
+    # install -Dm444 build/outputs/*.woff2 -t $out/share/fonts/woff2
+    # install -Dm444 build/outputs/*.bdf -t $out/share/fonts/bdf
     install -Dm444 build/outputs/*.pcf -t $out/share/fonts/pcf
-    install -Dm444 build/outputs/*.otc -t $out/share/fonts/otc
-    install -Dm444 build/outputs/*.ttc -t $out/share/fonts/ttc
+    # install -Dm444 build/outputs/*.otc -t $out/share/fonts/otc
+    # install -Dm444 build/outputs/*.ttc -t $out/share/fonts/ttc
 
     runHook postInstall
   '';
@@ -70,10 +56,13 @@ python312Packages.buildPythonPackage rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
+    homepage = "https://github.com/TakWolf/ark-pixel-font";
     description = "Open source pan-CJK pixel font";
-    homepage = "https://ark-pixel-font.takwolf.com/";
-    license = lib.licenses.ofl;
-    maintainers = with lib.maintainers; [ h7x4 ];
     platforms = lib.platforms.all;
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [
+      TakWolf
+      h7x4
+    ];
   };
 }
diff --git a/pkgs/development/python-modules/bdffont/default.nix b/pkgs/development/python-modules/bdffont/default.nix
index c4ac42a60452..0a195e5b9a24 100644
--- a/pkgs/development/python-modules/bdffont/default.nix
+++ b/pkgs/development/python-modules/bdffont/default.nix
@@ -27,8 +27,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "bdffont" ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     homepage = "https://github.com/TakWolf/bdffont";
     description = "A library for manipulating Glyph Bitmap Distribution Format (BDF) Fonts";
diff --git a/pkgs/development/python-modules/character-encoding-utils/default.nix b/pkgs/development/python-modules/character-encoding-utils/default.nix
index 83d01916d3c6..2e520f79532e 100644
--- a/pkgs/development/python-modules/character-encoding-utils/default.nix
+++ b/pkgs/development/python-modules/character-encoding-utils/default.nix
@@ -27,8 +27,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "character_encoding_utils" ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     homepage = "https://github.com/TakWolf/character-encoding-utils";
     description = "Some character encoding utils";
diff --git a/pkgs/development/python-modules/pcffont/default.nix b/pkgs/development/python-modules/pcffont/default.nix
index db83e7f9c5e2..f3b25950b519 100644
--- a/pkgs/development/python-modules/pcffont/default.nix
+++ b/pkgs/development/python-modules/pcffont/default.nix
@@ -30,8 +30,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pcffont" ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     homepage = "https://github.com/TakWolf/pcffont";
     description = "A library for manipulating Portable Compiled Format (PCF) Fonts";
diff --git a/pkgs/development/python-modules/pixel-font-builder/default.nix b/pkgs/development/python-modules/pixel-font-builder/default.nix
index aab3ba2d8c8f..f23144f0a4b2 100644
--- a/pkgs/development/python-modules/pixel-font-builder/default.nix
+++ b/pkgs/development/python-modules/pixel-font-builder/default.nix
@@ -40,8 +40,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pixel_font_builder" ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     homepage = "https://github.com/TakWolf/pixel-font-builder";
     description = "Library that helps create pixel style fonts";
diff --git a/pkgs/development/python-modules/unidata-blocks/default.nix b/pkgs/development/python-modules/unidata-blocks/default.nix
index 793cbc7428a0..ba995a2eb302 100644
--- a/pkgs/development/python-modules/unidata-blocks/default.nix
+++ b/pkgs/development/python-modules/unidata-blocks/default.nix
@@ -24,16 +24,12 @@ buildPythonPackage rec {
 
   build-system = [ hatchling ];
 
-  dependencies = [
-    langcodes
-  ];
+  dependencies = [ langcodes ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "unidata_blocks" ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     homepage = "https://github.com/TakWolf/unidata-blocks";
     description = "Library that helps query unicode blocks by Blocks.txt";
