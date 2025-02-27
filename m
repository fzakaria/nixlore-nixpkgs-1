From: "zi3m5f" <113244000+zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lunatask: switch to nix-update-script
Date: Thu, 27 Feb 2025 19:23:45 +0000
Message-ID: <385622.patch.36bcc71a96a6@nixpkgs.nixlore.dev>
In-Reply-To: <385622@nixpkgs.nixlore.dev>
References: <385622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385622/commits/36bcc71a96a63740e8338d7187a21011fecf0cf5
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The custom update script is no longer needed since downloads are now
provided as github releases.
---
 pkgs/by-name/lu/lunatask/package.nix |  3 ++-
 pkgs/by-name/lu/lunatask/update.py   | 18 ------------------
 2 files changed, 2 insertions(+), 19 deletions(-)
 delete mode 100755 pkgs/by-name/lu/lunatask/update.py

diff --git a/pkgs/by-name/lu/lunatask/package.nix b/pkgs/by-name/lu/lunatask/package.nix
index 1ad77ecf0425..6f85766f53c0 100644
--- a/pkgs/by-name/lu/lunatask/package.nix
+++ b/pkgs/by-name/lu/lunatask/package.nix
@@ -2,6 +2,7 @@
   lib,
   appimageTools,
   fetchurl,
+  nix-update-script,
 }:
 
 let
@@ -28,7 +29,7 @@ appimageTools.wrapType2 {
       --replace-fail 'Exec=AppRun' 'Exec=lunatask'
   '';
 
-  passthru.updateScript = ./update.py;
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "All-in-one encrypted todo list, notebook, habit and mood tracker, pomodoro timer, and journaling app";
diff --git a/pkgs/by-name/lu/lunatask/update.py b/pkgs/by-name/lu/lunatask/update.py
deleted file mode 100755
index 128b7e78fbaf..000000000000
--- a/pkgs/by-name/lu/lunatask/update.py
+++ /dev/null
@@ -1,18 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i python --packages python3 python3Packages.feedparser common-updater-scripts
-"""
-Parses the latest version from atom feed and runs update-source-version
-"""
-
-import subprocess
-import feedparser
-
-URL = "https://lunatask.app/releases/atom.xml"
-
-feed = feedparser.parse(URL)
-
-latest_entry = feed.entries[0]
-
-latest_version = latest_entry.title.split()[-1].lstrip("v")
-
-subprocess.run(["update-source-version", "lunatask", latest_version], check=True)
