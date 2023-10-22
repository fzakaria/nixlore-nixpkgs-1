From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kodi.packages: various fixups
Date: Sun, 22 Oct 2023 09:14:33 +0000
Message-ID: <262693.patch.7bd6808f9a68@nixpkgs.nixlore.dev>
In-Reply-To: <262693@nixpkgs.nixlore.dev>
References: <262693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262693/commits/7bd6808f9a6831eadb90abfd3bd68c5999c930b9
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/kodi/addons/backports-zoneinfo/default.nix      | 4 ++++
 .../video/kodi/addons/catchuptvandmore/default.nix        | 8 ++++++--
 pkgs/applications/video/kodi/addons/codequick/default.nix | 4 ++++
 pkgs/applications/video/kodi/addons/htmlement/default.nix | 6 +++++-
 pkgs/applications/video/kodi/addons/pyqrcode/default.nix  | 4 ++++
 pkgs/applications/video/kodi/addons/pytz/default.nix      | 4 ++++
 pkgs/applications/video/kodi/addons/tzdata/default.nix    | 4 ++++
 pkgs/applications/video/kodi/addons/tzlocal/default.nix   | 4 ++++
 .../applications/video/kodi/addons/youtube-dl/default.nix | 4 ++++
 9 files changed, 39 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/backports-zoneinfo/default.nix b/pkgs/applications/video/kodi/addons/backports-zoneinfo/default.nix
index b0d5febae792..ae257dbb8869 100644
--- a/pkgs/applications/video/kodi/addons/backports-zoneinfo/default.nix
+++ b/pkgs/applications/video/kodi/addons/backports-zoneinfo/default.nix
@@ -13,6 +13,10 @@ buildKodiAddon rec {
 
   propagatedBuildInputs = [ tzdata ];
 
+  passthru = {
+    pythonPath = "lib";
+  };
+
   meta = with lib; {
     homepage = "https://pypi.org/project/backports.zoneinfo/";
     description =
diff --git a/pkgs/applications/video/kodi/addons/catchuptvandmore/default.nix b/pkgs/applications/video/kodi/addons/catchuptvandmore/default.nix
index 5708f1b488a3..79a19d7c4366 100644
--- a/pkgs/applications/video/kodi/addons/catchuptvandmore/default.nix
+++ b/pkgs/applications/video/kodi/addons/catchuptvandmore/default.nix
@@ -10,8 +10,8 @@ buildKodiAddon rec {
   src = fetchFromGitHub {
     owner = "Catch-up-TV-and-More";
     repo = "plugin.video.catchuptvandmore";
-    rev = "9ffa2aa80a9d4f8cbfd3b37ee6bf287487a9d280";
-    hash = "sha256-ayQaV1m0AllGpZjAD1NyttbrLdiZlwi1HWXhMpKcNug=";
+    rev = "b8fd0772e5197be8803b983b5de559a1ddd7da1d";
+    hash = "sha256-lsEv7h2Xo1ML85RBGRczagkHhYEy/5hQTmOMq+sPDg0=";
   };
 
   propagatedBuildInputs = [
@@ -28,6 +28,10 @@ buildKodiAddon rec {
     catchuptvandmore-images
   ];
 
+  passthru = {
+    pythonPath = "resources/lib";
+  };
+
   meta = with lib; {
     homepage =
       "https://github.com/Catch-up-TV-and-More/plugin.video.catchuptvandmore";
diff --git a/pkgs/applications/video/kodi/addons/codequick/default.nix b/pkgs/applications/video/kodi/addons/codequick/default.nix
index 9f755216c8c8..b7fb43a6f5da 100644
--- a/pkgs/applications/video/kodi/addons/codequick/default.nix
+++ b/pkgs/applications/video/kodi/addons/codequick/default.nix
@@ -15,6 +15,10 @@ buildKodiAddon rec {
 
   propagatedBuildInputs = [ youtube-dl requests ];
 
+  passthru = {
+    pythonPath = "lib";
+  };
+
   meta = with lib; {
     homepage = "https://github.com/willforde/script.module.codequick/";
     description = "Kodi addon framework";
diff --git a/pkgs/applications/video/kodi/addons/htmlement/default.nix b/pkgs/applications/video/kodi/addons/htmlement/default.nix
index c169c0f24f03..a528a402b17e 100644
--- a/pkgs/applications/video/kodi/addons/htmlement/default.nix
+++ b/pkgs/applications/video/kodi/addons/htmlement/default.nix
@@ -8,7 +8,11 @@ buildKodiAddon rec {
   src = fetchzip {
     url =
       "https://mirrors.kodi.tv/addons/nexus/${namespace}/${namespace}-${version}.zip";
-    sha256 = "sha256-CCCPAEB39dWpNsgoBqCKpLLXmqBI/v0wnnbCTRhYGzE=";
+    sha256 = "sha256-As9DsZBHepM4+HkMuEI+aTg6LVsAyKp2H2diQuRv/48=";
+  };
+
+  passthru = {
+    pythonPath = "lib";
   };
 
   meta = with lib; {
diff --git a/pkgs/applications/video/kodi/addons/pyqrcode/default.nix b/pkgs/applications/video/kodi/addons/pyqrcode/default.nix
index eb352a9469a1..2069ae7fd634 100644
--- a/pkgs/applications/video/kodi/addons/pyqrcode/default.nix
+++ b/pkgs/applications/video/kodi/addons/pyqrcode/default.nix
@@ -11,6 +11,10 @@ buildKodiAddon rec {
     sha256 = "sha256-amqEdEu3gXlshWBzCXBE7myjaVB9fLBwA91YHadoIFg=";
   };
 
+  passthru = {
+    pythonPath = "lib";
+  };
+
   meta = with lib; {
     homepage = "https://pypi.org/project/PyQRCode/";
     description = "Python 3 module to generate QR Codes";
diff --git a/pkgs/applications/video/kodi/addons/pytz/default.nix b/pkgs/applications/video/kodi/addons/pytz/default.nix
index 25266f938e0b..2fe76d064320 100644
--- a/pkgs/applications/video/kodi/addons/pytz/default.nix
+++ b/pkgs/applications/video/kodi/addons/pytz/default.nix
@@ -12,6 +12,10 @@ buildKodiAddon rec {
     hash = "sha256-NEMlBgeX2ignIGo21BzkN8QYdyYzUUwY3Tko9fY8xow=";
   };
 
+  passthru = {
+    pythonPath = "lib";
+  };
+
   meta = with lib; {
     homepage = "https://github.com/powlo/script.module.pytz";
     description = "XBMC script wrapper around pytz";
diff --git a/pkgs/applications/video/kodi/addons/tzdata/default.nix b/pkgs/applications/video/kodi/addons/tzdata/default.nix
index 1fd7b7d72a49..5bec787b610f 100644
--- a/pkgs/applications/video/kodi/addons/tzdata/default.nix
+++ b/pkgs/applications/video/kodi/addons/tzdata/default.nix
@@ -11,6 +11,10 @@ buildKodiAddon rec {
     sha256 = "sha256-GnoFw7l8l/mYqvPO5TJSPy6TyTicGT36wFr54v8oAmY=";
   };
 
+  passthru = {
+    pythonPath = "lib";
+  };
+
   meta = with lib; {
     homepage = "https://pypi.org/project/tzdata/";
     description = "Python package wrapping the IANA time zone database";
diff --git a/pkgs/applications/video/kodi/addons/tzlocal/default.nix b/pkgs/applications/video/kodi/addons/tzlocal/default.nix
index 85460569bb3f..d07ab9168adb 100644
--- a/pkgs/applications/video/kodi/addons/tzlocal/default.nix
+++ b/pkgs/applications/video/kodi/addons/tzlocal/default.nix
@@ -14,6 +14,10 @@ buildKodiAddon rec {
 
   propagatedBuildInputs = [ tzdata backports-zoneinfo ];
 
+  passthru = {
+    pythonPath = "lib";
+  };
+
   meta = with lib; {
     homepage = "https://github.com/regebro/tzlocal";
     description =
diff --git a/pkgs/applications/video/kodi/addons/youtube-dl/default.nix b/pkgs/applications/video/kodi/addons/youtube-dl/default.nix
index 24b9537fee6e..e543da2f05ab 100644
--- a/pkgs/applications/video/kodi/addons/youtube-dl/default.nix
+++ b/pkgs/applications/video/kodi/addons/youtube-dl/default.nix
@@ -14,6 +14,10 @@ buildKodiAddon rec {
 
   propagatedBuildInputs = [ signals kodi-six ];
 
+  passthru = {
+    pythonPath = "lib";
+  };
+
   meta = with lib; {
     homepage =
       "https://github.com/Catch-up-TV-and-More/script.module.youtube.dl";
