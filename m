From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] butterfly: 2.3.1 -> 2.3.2
Date: Mon, 23 Jun 2025 20:33:52 +0000
Message-ID: <419372.patch.4d6b11e348db@nixpkgs.nixlore.dev>
In-Reply-To: <419372@nixpkgs.nixlore.dev>
References: <419372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419372/commits/4d6b11e348dbce95346f751543ac98ab3acdfd0a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/butterfly/package.nix       | 8 ++++----
 pkgs/by-name/bu/butterfly/pubspec.lock.json | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bu/butterfly/package.nix b/pkgs/by-name/bu/butterfly/package.nix
index 0b6a923d5d49..ce9f24d44677 100644
--- a/pkgs/by-name/bu/butterfly/package.nix
+++ b/pkgs/by-name/bu/butterfly/package.nix
@@ -11,13 +11,13 @@
 
 flutter329.buildFlutterApplication rec {
   pname = "butterfly";
-  version = "2.3.1";
+  version = "2.3.2";
 
   src = fetchFromGitHub {
     owner = "LinwoodDev";
     repo = "Butterfly";
     tag = "v${version}";
-    hash = "sha256-/lwMKanoSM8oARBqQJ3hL23Z5sobLDwtL5RsxFgN5ew=";
+    hash = "sha256-eAkepyZm4WgPo8ieBbWHoSSv/Zfr9U9HCsbxEyrzy0Y=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
@@ -26,7 +26,7 @@ flutter329.buildFlutterApplication rec {
 
   gitHashes = {
     dart_leap = "sha256-oO5851cIdrW/asgOePxvwUgjn1XchkH9CKJUruvlLYI=";
-    lw_file_system = "sha256-YWAInZw2FQzqGnopZr4oB1ZM5q0gjM65fvC4uhzl7gE=";
+    lw_file_system = "sha256-P5zr781SKHqZGwM2dNRi0O53oZuaY2zaM7q2Z7th0F4=";
     networker = "sha256-/3jFIZj66hWbTcIQx9OB5QRrukcBT4zpek+56AVaGIA=";
     lw_file_system_api = "sha256-/Ur9zu4Ovb4x8j1n6Q6FWFuJ9yp92YQG3b7H5CMf3II=";
     lw_sysapi = "sha256-oGs5q8N46WNcRzbsgsPB/6fVBH3g9utK4tlXBpwU4Qc=";
@@ -54,7 +54,7 @@ flutter329.buildFlutterApplication rec {
         '';
     updateScript = _experimental-update-script-combinators.sequence [
       (gitUpdater {
-        ignoredVersions = ".*rc.*";
+        ignoredVersions = ".*(rc|beta).*";
         rev-prefix = "v";
       })
       (_experimental-update-script-combinators.copyAttrOutputToFile "butterfly.pubspecSource" ./pubspec.lock.json)
diff --git a/pkgs/by-name/bu/butterfly/pubspec.lock.json b/pkgs/by-name/bu/butterfly/pubspec.lock.json
index 8e9c6ab8b4b2..1e8eb7233e3b 100644
--- a/pkgs/by-name/bu/butterfly/pubspec.lock.json
+++ b/pkgs/by-name/bu/butterfly/pubspec.lock.json
@@ -197,7 +197,7 @@
         "relative": true
       },
       "source": "path",
-      "version": "2.3.1"
+      "version": "2.3.2"
     },
     "camera": {
       "dependency": "direct main",
@@ -986,8 +986,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/lw_file_system",
-        "ref": "08f472ba88112647b4a7b94dff57d74ed897e062",
-        "resolved-ref": "08f472ba88112647b4a7b94dff57d74ed897e062",
+        "ref": "ad67d9835e5fc673c9e7d1bcaad10c89423d4b61",
+        "resolved-ref": "ad67d9835e5fc673c9e7d1bcaad10c89423d4b61",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
