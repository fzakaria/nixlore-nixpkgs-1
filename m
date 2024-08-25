From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotdl: 4.2.5 -> 4.2.6
Date: Sun, 25 Aug 2024 20:35:32 +0000
Message-ID: <337335.patch.935008fd7542@nixpkgs.nixlore.dev>
In-Reply-To: <337335@nixpkgs.nixlore.dev>
References: <337335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337335/commits/935008fd7542025b32c33a1d520dea3d49e17c5f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/spotDL/spotify-downloader/compare/refs/tags/v4.2.5...v4.2.6

Changelog: https://github.com/spotDL/spotify-downloader/releases/tag/v4.2.6
---
 pkgs/tools/audio/spotdl/default.nix           |  9 +--
 .../audio/spotdl/is_lrc_valid-failure.patch   | 65 -------------------
 2 files changed, 2 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/tools/audio/spotdl/is_lrc_valid-failure.patch

diff --git a/pkgs/tools/audio/spotdl/default.nix b/pkgs/tools/audio/spotdl/default.nix
index 0131d64ba824..31c825c56cd3 100644
--- a/pkgs/tools/audio/spotdl/default.nix
+++ b/pkgs/tools/audio/spotdl/default.nix
@@ -6,25 +6,21 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "spotdl";
-  version = "4.2.5";
+  version = "4.2.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "spotDL";
     repo = "spotify-downloader";
     rev = "refs/tags/v${version}";
-    hash = "sha256-vxMhFs2mLbVQndlC2UpeDP+M4pwU9Y4cZHbZ8y3vWbI=";
+    hash = "sha256-OhZXxGkcO/dlYth9xUnpd/IbyvsbjMzwqQ9lPSvnFSs=";
   };
 
   build-system = with python3.pkgs; [ poetry-core ];
 
   pythonRelaxDeps = true;
 
-  # Remove when https://github.com/spotDL/spotify-downloader/issues/2119 is fixed
-  patches = [ ./is_lrc_valid-failure.patch ];
-
   dependencies = with python3.pkgs; [
-    bandcamp-api
     beautifulsoup4
     fastapi
     mutagen
@@ -36,7 +32,6 @@ python3.pkgs.buildPythonApplication rec {
     rapidfuzz
     requests
     rich
-    setuptools
     soundcloud-v2
     spotipy
     syncedlyrics
diff --git a/pkgs/tools/audio/spotdl/is_lrc_valid-failure.patch b/pkgs/tools/audio/spotdl/is_lrc_valid-failure.patch
deleted file mode 100644
index e419bca125d2..000000000000
--- a/pkgs/tools/audio/spotdl/is_lrc_valid-failure.patch
+++ /dev/null
@@ -1,65 +0,0 @@
-From 0c1357470450d98b3b7fe5444ac460ba9ee04425 Mon Sep 17 00:00:00 2001
-From: Jeremy Cutler <jerz4lunch@users.noreply.github.com>
-Date: Mon, 17 Jun 2024 02:19:33 -0700
-Subject: [PATCH 1/2] Update lrc.py for updated function in python-syncedlyrics
-
-See syncedlyrics commit: [here](https://github.com/moehmeni/syncedlyrics/commit/64d3f9de3d17bec69cbc3b3b5acd1ab847fde4b2)
----
- spotdl/utils/lrc.py | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/spotdl/utils/lrc.py b/spotdl/utils/lrc.py
-index 726fefbee..e59490b53 100644
---- a/spotdl/utils/lrc.py
-+++ b/spotdl/utils/lrc.py
-@@ -7,7 +7,7 @@
- from pathlib import Path
-
- from syncedlyrics import search as syncedlyrics_search
--from syncedlyrics.utils import is_lrc_valid, save_lrc_file
-+from syncedlyrics.utils import has_translation, save_lrc_file
-
- from spotdl.types.song import Song
-
-@@ -25,7 +25,7 @@ def generate_lrc(song: Song, output_file: Path):
-     - output_file: Path to the output file
-     """
-
--    if song.lyrics and is_lrc_valid(song.lyrics):
-+    if song.lyrics and has_translation(song.lyrics):
-         lrc_data = song.lyrics
-     else:
-         try:
-
-From bfa9456049132e64b5c83655bdeae7c9dcd1b532 Mon Sep 17 00:00:00 2001
-From: Jeremy Cutler <jerz4lunch@users.noreply.github.com>
-Date: Wed, 26 Jun 2024 18:06:59 -0700
-Subject: [PATCH 2/2] Update lrc.py
-
-Seems to have fixed the update of syncedlyrics to 1.0.0
----
- spotdl/utils/lrc.py | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/spotdl/utils/lrc.py b/spotdl/utils/lrc.py
-index e59490b53..cf7478214 100644
---- a/spotdl/utils/lrc.py
-+++ b/spotdl/utils/lrc.py
-@@ -7,7 +7,7 @@
- from pathlib import Path
-
- from syncedlyrics import search as syncedlyrics_search
--from syncedlyrics.utils import has_translation, save_lrc_file
-+from syncedlyrics.utils import has_translation, Lyrics
-
- from spotdl.types.song import Song
-
-@@ -34,7 +34,7 @@ def generate_lrc(song: Song, output_file: Path):
-             lrc_data = None
-
-     if lrc_data:
--        save_lrc_file(str(output_file.with_suffix(".lrc")), lrc_data)
-+        Lyrics.save_lrc_file(str(output_file.with_suffix(".lrc")), lrc_data)
-         logger.debug("Saved lrc file for %s", song.display_name)
-     else:
-         logger.debug("No lrc file found for %s", song.display_name)
