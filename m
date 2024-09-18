From: "zi3m5f" <113244000+zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunatask: add update script
Date: Wed, 18 Sep 2024 16:51:43 +0000
Message-ID: <342842.patch.0b8f6029b66b@nixpkgs.nixlore.dev>
In-Reply-To: <342842@nixpkgs.nixlore.dev>
References: <342842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342842/commits/0b8f6029b66b54ff558eafbe94ecf6c0d8f5e750
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add python update script which parses latest version from atom feed and calls `update-source-version`.
Additionally set meta.changelog url.

Tested with `nix-shell maintainers/scripts/update.nix --argstr package lunatask`.
---
 pkgs/applications/misc/lunatask/default.nix |  3 +++
 pkgs/applications/misc/lunatask/update.py   | 18 ++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100755 pkgs/applications/misc/lunatask/update.py

diff --git a/pkgs/applications/misc/lunatask/default.nix b/pkgs/applications/misc/lunatask/default.nix
index dda7343d25e1..8850ec597fee 100644
--- a/pkgs/applications/misc/lunatask/default.nix
+++ b/pkgs/applications/misc/lunatask/default.nix
@@ -24,6 +24,8 @@ appimageTools.wrapType2 rec {
       --replace 'Exec=AppRun' 'Exec=${pname}'
   '';
 
+  passthru.updateScript = ./update.py;
+
   meta = with lib; {
     description = "All-in-one encrypted todo list, notebook, habit and mood tracker, pomodoro timer, and journaling app";
     longDescription = ''
@@ -31,6 +33,7 @@ appimageTools.wrapType2 rec {
     '';
     homepage = "https://lunatask.app";
     downloadPage = "https://lunatask.app/download";
+    changelog = "https://lunatask.app/releases/${version}";
     license = licenses.unfree;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     maintainers = with maintainers; [ henkery ];
diff --git a/pkgs/applications/misc/lunatask/update.py b/pkgs/applications/misc/lunatask/update.py
new file mode 100755
index 000000000000..128b7e78fbaf
--- /dev/null
+++ b/pkgs/applications/misc/lunatask/update.py
@@ -0,0 +1,18 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python --packages python3 python3Packages.feedparser common-updater-scripts
+"""
+Parses the latest version from atom feed and runs update-source-version
+"""
+
+import subprocess
+import feedparser
+
+URL = "https://lunatask.app/releases/atom.xml"
+
+feed = feedparser.parse(URL)
+
+latest_entry = feed.entries[0]
+
+latest_version = latest_entry.title.split()[-1].lstrip("v")
+
+subprocess.run(["update-source-version", "lunatask", latest_version], check=True)
