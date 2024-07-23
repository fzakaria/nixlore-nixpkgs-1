From: "Patrick Steinhardt" <ps@pks.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.sendtokodi: remove dependency on youtube_dl
Date: Tue, 23 Jul 2024 18:31:21 +0000
Message-ID: <329468.patch.11e63948e41a@nixpkgs.nixlore.dev>
In-Reply-To: <329468@nixpkgs.nixlore.dev>
References: <329468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329468/commits/11e63948e41ac74d98cc838411c732cb4f822c47
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sendtokodi plugin for Kodi can use both yt-dlp and youtube_dl to
play back various URLs. Both of these packages have been susceptible to
CVE-2024-38519. But while yt-dlp is still maintained and was patched,
youtube_dl is unmaintained and thus known-vulnerable.

Patch out the dependency on youtube_dl so that sendtokodi will only ever
use yt-dlp to resolve URLs.

(cherry picked from commit 788306fc82c05e46855e72478156ccb85651563c)
---
 .../video/kodi/addons/sendtokodi/default.nix   | 13 ++++++++-----
 .../addons/sendtokodi/use-packaged-deps.patch  | 16 ----------------
 .../sendtokodi/use-packaged-yt-dlp.patch       | 18 ++++++++++++++++++
 3 files changed, 26 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/applications/video/kodi/addons/sendtokodi/use-packaged-deps.patch
 create mode 100644 pkgs/applications/video/kodi/addons/sendtokodi/use-packaged-yt-dlp.patch

diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
index f6946842ded4..f801be10f35f 100644
--- a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
+++ b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
@@ -13,7 +13,10 @@ buildKodiAddon rec {
   };
 
   patches = [
-    ./use-packaged-deps.patch
+    # Unconditionally depend on packaged yt-dlp. This removes the ability to
+    # use youtube_dl, which is unmaintained and considered vulnerable (see
+    # CVE-2024-38519).
+    ./use-packaged-yt-dlp.patch
   ];
 
   propagatedBuildInputs = [
@@ -26,14 +29,14 @@ buildKodiAddon rec {
   '';
 
   passthru = {
-    # Instead of the vendored libraries, we propagate youtube-dl and yt-dlp via
-    # the Python path.
-    pythonPath = with kodi.pythonPackages; makePythonPath [ youtube-dl yt-dlp ];
+    # Instead of the vendored libraries, we propagate yt-dlp via the Python
+    # path.
+    pythonPath = with kodi.pythonPackages; makePythonPath [ yt-dlp ];
   };
 
   meta = with lib; {
     homepage = "https://github.com/firsttris/plugin.video.sendtokodi";
-    description = "Plays various stream sites on Kodi using youtube-dl";
+    description = "Plays various stream sites on Kodi using yt-dlp";
     license = licenses.mit;
     maintainers = teams.kodi.members ++ [ maintainers.pks ];
   };
diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/use-packaged-deps.patch b/pkgs/applications/video/kodi/addons/sendtokodi/use-packaged-deps.patch
deleted file mode 100644
index abfea58a7ceb..000000000000
--- a/pkgs/applications/video/kodi/addons/sendtokodi/use-packaged-deps.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/service.py b/service.py
-index 1d7b6e4..9782993 100644
---- a/service.py
-+++ b/service.py
-@@ -241,9 +241,9 @@ def playlistIndex(url, playlist):
- 
- # Use the chosen resolver while forcing to use youtube_dl on legacy python 2 systems (dlp is python 3.6+)
- if xbmcplugin.getSetting(int(sys.argv[1]),"resolver") == "0" or sys.version_info[0] == 2:
--    from lib.youtube_dl import YoutubeDL
-+    from youtube_dl import YoutubeDL
- else:
--    from lib.yt_dlp import YoutubeDL
-+    from yt_dlp import YoutubeDL
-     
- # patch broken strptime (see above)
- patch_strptime()
diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/use-packaged-yt-dlp.patch b/pkgs/applications/video/kodi/addons/sendtokodi/use-packaged-yt-dlp.patch
new file mode 100644
index 000000000000..b53e1a434fff
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/sendtokodi/use-packaged-yt-dlp.patch
@@ -0,0 +1,18 @@
+diff --git a/service.py b/service.py
+index 024ad9a..6ef71dd 100644
+--- a/service.py
++++ b/service.py
+@@ -243,11 +243,8 @@ def playlistIndex(url, playlist):
+ 
+ 
+ # Use the chosen resolver while forcing to use youtube_dl on legacy python 2 systems (dlp is python 3.6+)
+-if xbmcplugin.getSetting(int(sys.argv[1]),"resolver") == "0" or sys.version_info[0] == 2:
+-    from lib.youtube_dl import YoutubeDL
+-else:
+-    from lib.yt_dlp import YoutubeDL
+-    
++from yt_dlp import YoutubeDL
++
+ # patch broken strptime (see above)
+ patch_strptime()
+ 
