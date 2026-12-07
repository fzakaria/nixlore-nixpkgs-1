From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opsdroid: 0.30.0 -> 0.31.0
Date: Mon, 07 Dec 2026 11:07:50 +0000
Message-ID: <559242.c7480074582@nixpkgs.nixlore.dev>
In-Reply-To: <559242@nixpkgs.nixlore.dev>
References: <559242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559242#issuecomment-7480074582
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207110750.Zl49vU2z9ogO7uCv7KE_JoEqBWgPobJ2Gpxo6Kw5z_Q@z>

Well  `ollm` is also marked as insecure so we could also split all of the dependencies. [Upstream already splits them](https://github.com/opsdroid/opsdroid/blob/main/setup.cfg#L84) with extras_requires. In nixpkgs we could do this with `optional-dependencies`. What do you think?

Example Patch
```patch
diff --git a/pkgs/by-name/op/opsdroid/package.nix b/pkgs/by-name/op/opsdroid/package.nix
index 6be70b54901a..9eb3a36285b1 100644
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
@@ -46,18 +35,62 @@ python3Packages.buildPythonPackage rec {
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
+    connector_teams = [
+      # botbuilder-core
+    ];
+    connector_telegram = [
+      emoji
+    ];
+    parser_dialogflow = [
+      # dialogflow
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
```
