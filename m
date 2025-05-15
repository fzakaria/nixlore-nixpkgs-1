From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Thu, 15 May 2025 02:20:53 +0000
Message-ID: <407195.c2882025219@nixpkgs.nixlore.dev>
In-Reply-To: <407195@nixpkgs.nixlore.dev>
References: <407195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407195#issuecomment-2882025219
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the changes are okay, as there's no more collisions for 46-48. `fuzzy-clock` is handled in https://github.com/NixOS/nixpkgs/commit/e3e9b33034606c86544862cb9d08173f94ae2733.

`./update-extensions.py --skip-fetch` result:
```diff
diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
index 7aa61aa30e1d..aa244d164046 100644
--- a/pkgs/desktops/gnome/extensions/collisions.json
+++ b/pkgs/desktops/gnome/extensions/collisions.json
@@ -11,11 +11,6 @@
     "System_Monitor@bghome.gmail.com",
     "system-monitor@gnome-shell-extensions.gcampax.github.com"
   ],
-  "fuzzy-clock": [
-    "FuzzyClock@fire-man-x",
-    "FuzzyClock@johngoetz",
-    "fuzzy-clock@keepawayfromfire.co.uk"
-  ],
   "battery-time": [
     "batime@martin.zurowietz.de",
     "battery-time@eetumos.github.com",
@@ -29,6 +24,10 @@
     "mouse-follows-focus@crisidev.org",
     "mousefollowsfocus@matthes.biz"
   ],
+  "fuzzy-clock": [
+    "FuzzyClock@fire-man-x",
+    "FuzzyClock@johngoetz"
+  ],
   "power-profile-indicator": [
     "power-profile-indicator@laux.wtf",
     "power-profile@fthx"
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
index 222d9b77c8f3..b7dccfb07068 100755
--- a/pkgs/desktops/gnome/extensions/update-extensions.py
+++ b/pkgs/desktops/gnome/extensions/update-extensions.py
@@ -35,7 +35,7 @@ supported_versions = {
 }
 
 # shell versions that we want to put into the gnomeExtensions attr set
-versions_to_merge = ["45", "46", "47"]
+versions_to_merge = ["46", "47", "48"]
 
 # Some type alias to increase readability of complex compound types
 PackageName = str
```
