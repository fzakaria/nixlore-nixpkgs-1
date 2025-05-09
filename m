From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnomeExtensions/update: sort collision entries
Date: Fri, 09 May 2025 15:16:02 +0000
Message-ID: <405612.patch.a94d1d48ce9a@nixpkgs.nixlore.dev>
In-Reply-To: <405612@nixpkgs.nixlore.dev>
References: <405612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405612/commits/a94d1d48ce9a1aa23a0ecb0f59853ff570c83528
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json | 40 +++++++++----------
 .../gnome/extensions/update-extensions.py     |  2 +-
 2 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
index 7aa61aa30e1d..f1519050891a 100644
--- a/pkgs/desktops/gnome/extensions/collisions.json
+++ b/pkgs/desktops/gnome/extensions/collisions.json
@@ -3,42 +3,42 @@
     "Applications_Menu@rmy.pobox.com",
     "apps-menu@gnome-shell-extensions.gcampax.github.com"
   ],
-  "persian-calendar": [
-    "PersianCalendar@oxygenws.com",
-    "persian-calendar@iamrezamousavi.gmail.com"
+  "battery-time": [
+    "batime@martin.zurowietz.de",
+    "battery-time@eetumos.github.com",
+    "batterytime@typeof.pw"
   ],
-  "system-monitor": [
-    "System_Monitor@bghome.gmail.com",
-    "system-monitor@gnome-shell-extensions.gcampax.github.com"
+  "eur-usd": [
+    "eur-usd-gshell@vezza.github.com",
+    "usd-mxn-gshell@kinduff.github.com"
+  ],
+  "fullscreen-to-empty-workspace": [
+    "fullscreen-to-empty-workspace2@corgijan.dev",
+    "fullscreen-to-empty-workspace@aiono.dev"
   ],
   "fuzzy-clock": [
     "FuzzyClock@fire-man-x",
     "FuzzyClock@johngoetz",
     "fuzzy-clock@keepawayfromfire.co.uk"
   ],
-  "battery-time": [
-    "batime@martin.zurowietz.de",
-    "battery-time@eetumos.github.com",
-    "batterytime@typeof.pw"
+  "mouse-follows-focus": [
+    "mouse-follows-focus@crisidev.org",
+    "mousefollowsfocus@matthes.biz"
   ],
   "nepali-calendar": [
     "nepali-calendar-gs-extension@subashghimire.info.np",
     "nepali-date@biplab"
   ],
-  "mouse-follows-focus": [
-    "mouse-follows-focus@crisidev.org",
-    "mousefollowsfocus@matthes.biz"
+  "persian-calendar": [
+    "PersianCalendar@oxygenws.com",
+    "persian-calendar@iamrezamousavi.gmail.com"
   ],
   "power-profile-indicator": [
     "power-profile-indicator@laux.wtf",
     "power-profile@fthx"
   ],
-  "fullscreen-to-empty-workspace": [
-    "fullscreen-to-empty-workspace2@corgijan.dev",
-    "fullscreen-to-empty-workspace@aiono.dev"
-  ],
-  "eur-usd": [
-    "eur-usd-gshell@vezza.github.com",
-    "usd-mxn-gshell@kinduff.github.com"
+  "system-monitor": [
+    "System_Monitor@bghome.gmail.com",
+    "system-monitor@gnome-shell-extensions.gcampax.github.com"
   ]
 }
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
index 222d9b77c8f3..ce50870049a7 100755
--- a/pkgs/desktops/gnome/extensions/update-extensions.py
+++ b/pkgs/desktops/gnome/extensions/update-extensions.py
@@ -351,7 +351,7 @@ def find_collisions(
                 package_name_registry.setdefault(pname, set()).add(uuid)
     return {
         pname: sorted(uuids)
-        for pname, uuids in package_name_registry.items()
+        for pname, uuids in sorted(package_name_registry.items())
         if len(uuids) > 1
     }
 
