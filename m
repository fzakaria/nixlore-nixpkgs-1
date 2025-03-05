From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] librewolf: 134.0 -> 134.0.1
Date: Wed, 05 Mar 2025 20:23:43 +0000
Message-ID: <387387.patch.6b2b74aaa768@nixpkgs.nixlore.dev>
In-Reply-To: <387387@nixpkgs.nixlore.dev>
References: <387387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387387/commits/6b2b74aaa7688fa467822d44e998065fec841923
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Franz Pletz <fpletz@fnordicwalking.de>
(cherry picked from commit ded5473358c3a080fd7df17341b71ce53f1cb2eb)
---
 .../networking/browsers/librewolf/src.json    | 10 +++----
 .../networking/browsers/librewolf/src.nix     | 26 +++++++++++--------
 2 files changed, 20 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/networking/browsers/librewolf/src.json b/pkgs/applications/networking/browsers/librewolf/src.json
index 5c645dc7165c..c97fdea4af83 100644
--- a/pkgs/applications/networking/browsers/librewolf/src.json
+++ b/pkgs/applications/networking/browsers/librewolf/src.json
@@ -1,11 +1,11 @@
 {
-  "packageVersion": "134.0-1",
+  "packageVersion": "134.0.1-1",
   "source": {
-    "rev": "134.0-1",
-    "sha256": "bu9ec9gK4b1OkC2Z1ycr/lmhrSB5TcIqcHXaZxf0Vmw="
+    "rev": "134.0.1-1",
+    "hash": "sha256-YtZb+VaJu+zofIjJUUx6FjVsEb1sCgFsGlxgP++Yki0="
   },
   "firefox": {
-    "version": "134.0",
-    "sha512": "EnWmhtwKJ7SN9K4FYWURUS9nbgNHTjCVslIerCWjhdNFqj6HhnFtvoEq9J4H1ysydyR5CJ1kiWjiAEygycNTRA=="
+    "version": "134.0.1",
+    "hash": "sha512-P0DKWnU6ZuCK9OixLXX+q2ewVn7P/TT1zwE/Sa64CczUWMgBHpRW3JAsJOr2JgeBF4dFFOtAzuVXTq/Ok+53LQ=="
   }
 }
diff --git a/pkgs/applications/networking/browsers/librewolf/src.nix b/pkgs/applications/networking/browsers/librewolf/src.nix
index ead541fa36d6..da05c980e09b 100644
--- a/pkgs/applications/networking/browsers/librewolf/src.nix
+++ b/pkgs/applications/networking/browsers/librewolf/src.nix
@@ -8,15 +8,19 @@ let
 in
 {
   inherit (src) packageVersion;
-  source = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "librewolf";
-    repo = "source";
-    fetchSubmodules = true;
-    inherit (src.source) rev sha256;
-  };
-  firefox = fetchurl {
-    url = "mirror://mozilla/firefox/releases/${src.firefox.version}/source/firefox-${src.firefox.version}.source.tar.xz";
-    inherit (src.firefox) sha512;
-  };
+  source = fetchFromGitea (
+    src.source
+    // {
+      domain = "codeberg.org";
+      owner = "librewolf";
+      repo = "source";
+      fetchSubmodules = true;
+    }
+  );
+  firefox = fetchurl (
+    src.firefox
+    // {
+      url = "mirror://mozilla/firefox/releases/${src.firefox.version}/source/firefox-${src.firefox.version}.source.tar.xz";
+    }
+  );
 }
