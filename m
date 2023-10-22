From: "M-Gregoire" <gregoire@martinache.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] feat: Some more fixups
Date: Sun, 22 Oct 2023 09:14:34 +0000
Message-ID: <262693.patch.7dead6ee7e44@nixpkgs.nixlore.dev>
In-Reply-To: <262693@nixpkgs.nixlore.dev>
References: <262693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262693/commits/7dead6ee7e44771ffc5cf55c1ed8ddd27e432d78
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kodi/addons/catchuptvandmore/default.nix    |  7 +++----
 .../video/kodi/addons/codequick/default.nix     |  6 ++----
 .../kodi/addons/inputstreamhelper/default.nix   | 14 ++++++++------
 .../video/kodi/addons/kodi-six/default.nix      | 10 +++++-----
 .../video/kodi/addons/pytz/default.nix          | 17 +++++++----------
 5 files changed, 25 insertions(+), 29 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/catchuptvandmore/default.nix b/pkgs/applications/video/kodi/addons/catchuptvandmore/default.nix
index 79a19d7c4366..a29a3649b2dc 100644
--- a/pkgs/applications/video/kodi/addons/catchuptvandmore/default.nix
+++ b/pkgs/applications/video/kodi/addons/catchuptvandmore/default.nix
@@ -1,6 +1,6 @@
 { lib, buildKodiAddon, fetchFromGitHub, addonUpdateScript, requests
 , inputstreamhelper, kodi-six, six, youtube-dl, codequick, pytz, pyqrcode
-, tzlocal, future, catchuptvandmore-images }:
+, tzlocal, future, catchuptvandmore-images, inputstream-adaptive }:
 
 buildKodiAddon rec {
   pname = "catchuptvandmore";
@@ -19,6 +19,7 @@ buildKodiAddon rec {
     pytz
     requests
     inputstreamhelper
+    inputstream-adaptive
     kodi-six
     six
     youtube-dl
@@ -28,9 +29,7 @@ buildKodiAddon rec {
     catchuptvandmore-images
   ];
 
-  passthru = {
-    pythonPath = "resources/lib";
-  };
+  passthru = { pythonPath = "resources/lib"; };
 
   meta = with lib; {
     homepage =
diff --git a/pkgs/applications/video/kodi/addons/codequick/default.nix b/pkgs/applications/video/kodi/addons/codequick/default.nix
index b7fb43a6f5da..3c3c77cdc078 100644
--- a/pkgs/applications/video/kodi/addons/codequick/default.nix
+++ b/pkgs/applications/video/kodi/addons/codequick/default.nix
@@ -13,11 +13,9 @@ buildKodiAddon rec {
     hash = "sha256-Rr9VYWrwn1RrCcQ0UdgOnQOoIrdB52JJ0pR4VI7dSAg=";
   };
 
-  propagatedBuildInputs = [ youtube-dl requests ];
+  propagatedBuildInputs = [ youtube-dl requests htmlement ];
 
-  passthru = {
-    pythonPath = "lib";
-  };
+  passthru = { pythonPath = "lib"; };
 
   meta = with lib; {
     homepage = "https://github.com/willforde/script.module.codequick/";
diff --git a/pkgs/applications/video/kodi/addons/inputstreamhelper/default.nix b/pkgs/applications/video/kodi/addons/inputstreamhelper/default.nix
index ceafe3b9c5ff..12724110732b 100644
--- a/pkgs/applications/video/kodi/addons/inputstreamhelper/default.nix
+++ b/pkgs/applications/video/kodi/addons/inputstreamhelper/default.nix
@@ -5,20 +5,22 @@ buildKodiAddon rec {
   version = "0.6.1+matrix.1";
 
   src = fetchzip {
-    url = "https://mirrors.kodi.tv/addons/nexus/${namespace}/${namespace}-${version}.zip";
+    url =
+      "https://mirrors.kodi.tv/addons/matrix/${namespace}/${namespace}-${version}.zip";
     sha256 = "sha256-v5fRikswmP+KVbxYibD0NbCK8leUnFbya5EtF1FmS0I=";
   };
 
   passthru = {
     pythonPath = "lib";
-    updateScript = addonUpdateScript {
-      attrPath = "kodi.packages.inputstreamhelper";
-    };
+    updateScript =
+      addonUpdateScript { attrPath = "kodi.packages.inputstreamhelper"; };
   };
 
   meta = with lib; {
-    homepage = "https://github.com/emilsvennesson/script.module.inputstreamhelper";
-    description = "A simple Kodi module that makes life easier for add-on developers relying on InputStream based add-ons and DRM playback";
+    homepage =
+      "https://github.com/emilsvennesson/script.module.inputstreamhelper";
+    description =
+      "A simple Kodi module that makes life easier for add-on developers relying on InputStream based add-ons and DRM playback";
     license = licenses.mit;
     maintainers = teams.kodi.members;
   };
diff --git a/pkgs/applications/video/kodi/addons/kodi-six/default.nix b/pkgs/applications/video/kodi/addons/kodi-six/default.nix
index 638b7c3b500b..cd57e93a3674 100644
--- a/pkgs/applications/video/kodi/addons/kodi-six/default.nix
+++ b/pkgs/applications/video/kodi/addons/kodi-six/default.nix
@@ -6,20 +6,20 @@ buildKodiAddon rec {
   version = "0.1.3.1";
 
   src = fetchzip {
-    url = "https://mirrors.kodi.tv/addons/nexus/${namespace}/${namespace}-${version}.zip";
+    url =
+      "https://mirrors.kodi.tv/addons/matrix/${namespace}/${namespace}-${version}.zip";
     sha256 = "sha256-nWz5CPoE0uVsZvWjI4q6y4ZKUnraTjTXLSJ1mK4YopI=";
   };
 
   passthru = {
     pythonPath = "libs";
-    updateScript = addonUpdateScript {
-      attrPath = "kodi.packages.kodi-six";
-    };
+    updateScript = addonUpdateScript { attrPath = "kodi.packages.kodi-six"; };
   };
 
   meta = with lib; {
     homepage = "https://github.com/romanvm/kodi.six";
-    description = "Wrappers around Kodi Python API for seamless Python 2/3 compatibility";
+    description =
+      "Wrappers around Kodi Python API for seamless Python 2/3 compatibility";
     license = licenses.gpl3Only;
     maintainers = teams.kodi.members;
   };
diff --git a/pkgs/applications/video/kodi/addons/pytz/default.nix b/pkgs/applications/video/kodi/addons/pytz/default.nix
index 2fe76d064320..483b05eb9f3a 100644
--- a/pkgs/applications/video/kodi/addons/pytz/default.nix
+++ b/pkgs/applications/video/kodi/addons/pytz/default.nix
@@ -1,20 +1,17 @@
-{ lib, buildKodiAddon, fetchFromGitHub, addonUpdateScript }:
+{ lib, buildKodiAddon, fetchzip, addonUpdateScript }:
 
 buildKodiAddon rec {
   pname = "pytz";
   namespace = "script.module.pytz";
-  version = "v2014.2";
+  version = "2023.3.0+matrix.1";
 
-  src = fetchFromGitHub {
-    owner = "powlo";
-    repo = "script.module.pytz";
-    rev = "0057604553d205b0cb586f646f92673efce7e7b7";
-    hash = "sha256-NEMlBgeX2ignIGo21BzkN8QYdyYzUUwY3Tko9fY8xow=";
+  src = fetchzip {
+    url =
+      "https://mirrors.kodi.tv/addons/matrix/${namespace}/${namespace}-${version}.zip";
+    sha256 = "sha256-GNUdxFetiuYUOvzOXS8oQwxIyUF7Y2q8lV/UftqVvQs=";
   };
 
-  passthru = {
-    pythonPath = "lib";
-  };
+  passthru = { pythonPath = "lib"; };
 
   meta = with lib; {
     homepage = "https://github.com/powlo/script.module.pytz";
