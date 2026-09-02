From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opsdroid: move optional dependencies to optional-dependencies
Date: Wed, 02 Sep 2026 18:52:06 +0000
Message-ID: <559242.patch.364e8bcb7f78@nixpkgs.nixlore.dev>
In-Reply-To: <559242@nixpkgs.nixlore.dev>
References: <559242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559242/commits/364e8bcb7f78450a284b2740f0c1418bd82e17ea
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md |  2 +
 pkgs/by-name/op/opsdroid/package.nix | 59 +++++++++++++++++++++-------
 2 files changed, 46 insertions(+), 15 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 7becfe2acb26..bb757c7658de 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -75,6 +75,8 @@
 
 - `zoom-us`'s `*XdgDesktopPortalSupport` arguments are deprecated in favor of `targetPkgs`.
 
+- `opsdroid`'s optional dependencies for connectors, databases and parsers have been moved to `optional-dependencies`
+
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
diff --git a/pkgs/by-name/op/opsdroid/package.nix b/pkgs/by-name/op/opsdroid/package.nix
index 6be70b54901a..6aef5ca78aa1 100644
--- a/pkgs/by-name/op/opsdroid/package.nix
+++ b/pkgs/by-name/op/opsdroid/package.nix
@@ -21,24 +21,13 @@ python3Packages.buildPythonPackage rec {
   dependencies = with python3Packages; [
     aiohttp
     aiohttp-middlewares
-    aiosqlite
     appdirs
     arrow
     babel
     bitstring
-    bleach
-    # botbuilder-core, connector for teams
-    certifi
     click
-    # dialogflow, connector for Dialogflow
-    dnspython
-    emoji
     get-video-properties
-    ibm-watson
     imagesize
-    (matrix-nio.override { withVodozemac = true; })
-    mattermostdriver
-    motor
     multidict
     nbconvert
     nbformat
@@ -46,18 +35,58 @@ python3Packages.buildPythonPackage rec {
     pkg-resources-backport # for pkg_resources
     puremagic
     pycron
-    python-olm
     pyyaml
     regex
     rich
-    slack-sdk
     tailer
     voluptuous
     watchgod
-    webexteamssdk
-    wrapt
   ];
 
+  # No `connector_teams` and `parser_dialogflow` since both `botbuilder-core` and
+  # `dialogflow` aren't packaged in nixpkgs.
+  optional-dependencies = with python3Packages; {
+    connector_matrix = [
+      bleach
+      (matrix-nio.override { withVodozemac = true; })
+    ];
+    connector_matrix_e2e = [
+      bleach
+      (matrix-nio.override { withVodozemac = true; })
+      python-olm
+    ];
+    connector_mattermost = [
+      mattermostdriver
+    ];
+    connector_slack = [
+      certifi
+      emoji
+      slack-sdk
+    ];
+    connector_webex = [
+      webexteamssdk
+    ];
+    connector_telegram = [
+      emoji
+    ];
+    parser_watson = [
+      ibm-watson
+    ];
+    database_redis = [
+      redis
+    ];
+    database_sqlite = [
+      aiosqlite
+    ];
+    database_mongo = [
+      motor
+      dnspython
+    ];
+    database_matrix = [
+      wrapt
+    ];
+  };
+
   passthru.python = python3Packages.python;
 
   # Tests are not included in releases
