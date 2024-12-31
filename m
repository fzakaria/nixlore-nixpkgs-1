From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] music-assistant: 2.3.2 -> 2.3.4
Date: Tue, 31 Dec 2024 14:09:38 +0000
Message-ID: <369680.patch.1ea563517606@nixpkgs.nixlore.dev>
In-Reply-To: <369680@nixpkgs.nixlore.dev>
References: <369680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369680/commits/1ea5635176062eae09a5a8c29fb31038b46befb2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/music-assistant/server/releases/tag/2.3.3
https://github.com/music-assistant/server/releases/tag/2.3.4
---
 .../music-assistant/dont-install-deps.patch   | 17 +++++-----
 pkgs/by-name/mu/music-assistant/ffmpeg.patch  | 34 +++++++++----------
 pkgs/by-name/mu/music-assistant/frontend.nix  |  4 +--
 pkgs/by-name/mu/music-assistant/package.nix   | 14 ++++++--
 pkgs/by-name/mu/music-assistant/providers.nix |  4 +--
 .../mu/music-assistant/update-providers.py    |  6 ++--
 6 files changed, 44 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/dont-install-deps.patch b/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
index d8a420ae0d92..652a4a072bcd 100644
--- a/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
+++ b/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
@@ -1,10 +1,10 @@
-diff --git a/music_assistant/server/helpers/util.py b/music_assistant/server/helpers/util.py
-index 3d342b73..a395fb46 100644
---- a/music_assistant/server/helpers/util.py
-+++ b/music_assistant/server/helpers/util.py
-@@ -117,30 +117,11 @@ async def load_provider_module(domain: str, requirements: list[str]) -> Provider
+diff --git a/music_assistant/helpers/util.py b/music_assistant/helpers/util.py
+index b6e5f2b4..0edead16 100644
+--- a/music_assistant/helpers/util.py
++++ b/music_assistant/helpers/util.py
+@@ -424,29 +424,11 @@ async def load_provider_module(domain: str, requirements: list[str]) -> Provider
      def _get_provider_module(domain: str) -> ProviderModuleType:
-         return importlib.import_module(f".{domain}", "music_assistant.server.providers")
+         return importlib.import_module(f".{domain}", "music_assistant.providers")
  
 -    # ensure module requirements are met
 -    for requirement in requirements:
@@ -29,8 +29,7 @@ index 3d342b73..a395fb46 100644
 -    # try loading the provider again to be safe
 -    # this will fail if something else is wrong (as it should)
 -    return await asyncio.to_thread(_get_provider_module, domain)
--
-+        raise RuntimeError(f"Missing dependencies for provider {domain}.")
++        raise RuntimeError(f"Missing dependencies for provider {domain}")
+ 
  
  def create_tempfile():
-     """Return a (named) temporary file."""
diff --git a/pkgs/by-name/mu/music-assistant/ffmpeg.patch b/pkgs/by-name/mu/music-assistant/ffmpeg.patch
index e0356bd4189b..158451304a34 100644
--- a/pkgs/by-name/mu/music-assistant/ffmpeg.patch
+++ b/pkgs/by-name/mu/music-assistant/ffmpeg.patch
@@ -1,7 +1,7 @@
-diff --git a/music_assistant/server/helpers/audio.py b/music_assistant/server/helpers/audio.py
-index 80310604..0a72bcfc 100644
---- a/music_assistant/server/helpers/audio.py
-+++ b/music_assistant/server/helpers/audio.py
+diff --git a/music_assistant/helpers/audio.py b/music_assistant/helpers/audio.py
+index dad3c5db..d1398d66 100644
+--- a/music_assistant/helpers/audio.py
++++ b/music_assistant/helpers/audio.py
 @@ -74,7 +74,7 @@ async def crossfade_pcm_parts(
          await outfile.write(fade_out_part)
      args = [
@@ -20,7 +20,7 @@ index 80310604..0a72bcfc 100644
      args += [
          "-acodec",
          pcm_format.content_type.name.lower(),
-@@ -812,7 +812,7 @@ async def get_file_stream(
+@@ -734,7 +734,7 @@ async def get_file_stream(
  async def check_audio_support() -> tuple[bool, bool, str]:
      """Check if ffmpeg is present (with/without libsoxr support)."""
      # check for FFmpeg presence
@@ -29,7 +29,7 @@ index 80310604..0a72bcfc 100644
      ffmpeg_present = returncode == 0 and "FFmpeg" in output.decode()
  
      # use globals as in-memory cache
-@@ -866,7 +866,7 @@ async def get_silence(
+@@ -789,7 +789,7 @@ async def get_silence(
          return
      # use ffmpeg for all other encodings
      args = [
@@ -38,11 +38,11 @@ index 80310604..0a72bcfc 100644
          "-hide_banner",
          "-loglevel",
          "quiet",
-diff --git a/music_assistant/server/helpers/ffmpeg.py b/music_assistant/server/helpers/ffmpeg.py
-index 0aaa9dcf..88cd9cdb 100644
---- a/music_assistant/server/helpers/ffmpeg.py
-+++ b/music_assistant/server/helpers/ffmpeg.py
-@@ -200,7 +200,7 @@ def get_ffmpeg_args(
+diff --git a/music_assistant/helpers/ffmpeg.py b/music_assistant/helpers/ffmpeg.py
+index 0405fc27..570f9157 100644
+--- a/music_assistant/helpers/ffmpeg.py
++++ b/music_assistant/helpers/ffmpeg.py
+@@ -213,7 +213,7 @@ def get_ffmpeg_args(  # noqa: PLR0915
  
      # generic args
      generic_args = [
@@ -51,11 +51,11 @@ index 0aaa9dcf..88cd9cdb 100644
          "-hide_banner",
          "-loglevel",
          loglevel,
-diff --git a/music_assistant/server/helpers/tags.py b/music_assistant/server/helpers/tags.py
-index c60ea526..162c4ab7 100644
---- a/music_assistant/server/helpers/tags.py
-+++ b/music_assistant/server/helpers/tags.py
-@@ -401,7 +401,7 @@ async def parse_tags(input_file: str, file_size: int | None = None) -> AudioTags
+diff --git a/music_assistant/helpers/tags.py b/music_assistant/helpers/tags.py
+index 55def74b..7c26e13d 100644
+--- a/music_assistant/helpers/tags.py
++++ b/music_assistant/helpers/tags.py
+@@ -387,7 +387,7 @@ async def parse_tags(input_file: str, file_size: int | None = None) -> AudioTags
      Input_file may be a (local) filename or URL accessible by ffmpeg.
      """
      args = (
@@ -64,7 +64,7 @@ index c60ea526..162c4ab7 100644
          "-hide_banner",
          "-loglevel",
          "fatal",
-@@ -462,7 +462,7 @@ async def get_embedded_image(input_file: str) -> bytes | None:
+@@ -448,7 +448,7 @@ async def get_embedded_image(input_file: str) -> bytes | None:
      Input_file may be a (local) filename or URL accessible by ffmpeg.
      """
      args = (
diff --git a/pkgs/by-name/mu/music-assistant/frontend.nix b/pkgs/by-name/mu/music-assistant/frontend.nix
index 5e3645598aa7..6e62e6a5e70a 100644
--- a/pkgs/by-name/mu/music-assistant/frontend.nix
+++ b/pkgs/by-name/mu/music-assistant/frontend.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "music-assistant-frontend";
-  version = "2.8.13";
+  version = "2.9.16";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-bbNIYVFASAdeF1c+Nrcb92wMEBhrCMI8NdQvYhGvbLI=";
+    hash = "sha256-bUtclj8GMq1JdC4tYNETl+l+TNF91y4yTANSpuOOm70=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index ebbd057f138a..a0064a1d9d80 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -27,14 +27,14 @@ in
 
 python.pkgs.buildPythonApplication rec {
   pname = "music-assistant";
-  version = "2.3.2";
+  version = "2.3.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "server";
     rev = "refs/tags/${version}";
-    hash = "sha256-q71LczFsJAvZaWCQg4Lgzg2XX4XDFvA3x255Re00D9Q=";
+    hash = "sha256-HV2R5zMTao8akUNZMGRKbU8BIxWmdjKFLsGMqA5cfBs=";
   };
 
   patches = [
@@ -57,6 +57,15 @@ python.pkgs.buildPythonApplication rec {
     setuptools
   ];
 
+  pythonRelaxDeps = [
+    "aiohttp"
+    "colorlog"
+    "cryptography"
+    "mashumaro"
+    "orjson"
+    "xmltodict"
+  ];
+
   dependencies =
     with python.pkgs;
     [
@@ -84,6 +93,7 @@ python.pkgs.buildPythonApplication rec {
       mashumaro
       memory-tempfile
       music-assistant-frontend
+      music-assistant-models
       orjson
       pillow
       python-slugify
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index f1428848fbc3..de18e7e5c543 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.3.2";
+  version = "2.3.4";
   providers = {
     airplay = ps: [
     ];
@@ -103,6 +103,6 @@
       ps: with ps; [
         yt-dlp
         ytmusicapi
-      ]; # missing yt-dlp-youtube-accesstoken
+      ];
   };
 }
diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
index d794719fea3c..1bbb14572e2a 100755
--- a/pkgs/by-name/mu/music-assistant/update-providers.py
+++ b/pkgs/by-name/mu/music-assistant/update-providers.py
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i python3 -p "python3.withPackages (ps: with ps; [ jinja2 mashumaro orjson aiofiles packaging ])" -p pyright ruff isort nixfmt-rfc-style
+#!nix-shell -I nixpkgs=./. -i python3 -p "music-assistant.python.withPackages (ps: music-assistant.dependencies ++ (with ps; [ jinja2 packaging ]))" -p pyright ruff isort nixfmt-rfc-style
 import asyncio
 import json
 import os.path
@@ -17,6 +17,7 @@ from urllib.request import urlopen
 
 from jinja2 import Environment
 from mashumaro.exceptions import MissingField
+from music_assistant_models.provider import ProviderManifest  # type: ignore
 from packaging.requirements import Requirement
 
 TEMPLATE = """# Do not edit manually, run ./update-providers.py
@@ -112,11 +113,10 @@ async def get_provider_manifests(version: str = "master") -> List:
 
         basedir = Path(os.path.join(tmp, f"server-{version}"))
         sys.path.append(str(basedir))
-        from music_assistant.common.models.provider import ProviderManifest  # type: ignore
 
         for fn in basedir.glob("**/manifest.json"):
             try:
-                manifests.append(await ProviderManifest.parse(fn))
+                manifests.append(await ProviderManifest.parse(str(fn)))
             except MissingField as ex:
                 print(f"Error parsing {fn}", ex)
 
