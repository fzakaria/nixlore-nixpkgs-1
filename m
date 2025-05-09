From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnomeExtensions: include extensions for GNOME 48
Date: Fri, 09 May 2025 15:16:03 +0000
Message-ID: <405612.patch.e3e9b3303460@nixpkgs.nixlore.dev>
In-Reply-To: <405612@nixpkgs.nixlore.dev>
References: <405612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405612/commits/e3e9b33034606c86544862cb9d08173f94ae2733
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/collisions.json      | 3 +--
 pkgs/desktops/gnome/extensions/default.nix          | 2 +-
 pkgs/desktops/gnome/extensions/extensionRenames.nix | 1 -
 pkgs/desktops/gnome/extensions/update-extensions.py | 2 +-
 4 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
index f1519050891a..f54e3852aeed 100644
--- a/pkgs/desktops/gnome/extensions/collisions.json
+++ b/pkgs/desktops/gnome/extensions/collisions.json
@@ -18,8 +18,7 @@
   ],
   "fuzzy-clock": [
     "FuzzyClock@fire-man-x",
-    "FuzzyClock@johngoetz",
-    "fuzzy-clock@keepawayfromfire.co.uk"
+    "FuzzyClock@johngoetz"
   ],
   "mouse-follows-focus": [
     "mouse-follows-focus@crisidev.org",
diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
index a8bb071473a3..db47ad5da68a 100644
--- a/pkgs/desktops/gnome/extensions/default.nix
+++ b/pkgs/desktops/gnome/extensions/default.nix
@@ -79,7 +79,7 @@ rec {
   gnome48Extensions = mapUuidNames (produceExtensionsList "48");
 
   # Keep the last three versions in here
-  gnomeExtensions = lib.trivial.pipe (gnome45Extensions // gnome46Extensions // gnome47Extensions) [
+  gnomeExtensions = lib.trivial.pipe (gnome46Extensions // gnome47Extensions // gnome48Extensions) [
     (v: builtins.removeAttrs v [ "__attrsFailEvaluation" ])
     # Apply some custom patches for automatically packaged extensions
     (callPackage ./extensionOverrides.nix { })
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
index e8494f6631da..6758dcace559 100644
--- a/pkgs/desktops/gnome/extensions/extensionRenames.nix
+++ b/pkgs/desktops/gnome/extensions/extensionRenames.nix
@@ -14,7 +14,6 @@
   "System_Monitor@bghome.gmail.com" = "system-monitor-2";
 
   "FuzzyClock@fire-man-x" = "fuzzy-clock-3";
-  "fuzzy-clock@keepawayfromfire.co.uk" = "fuzzy-clock-2";
   "FuzzyClock@johngoetz" = "fuzzy-clock";
 
   "battery-time@eetumos.github.com" = "battery-time-3";
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
index ce50870049a7..9faf6a574b1c 100755
--- a/pkgs/desktops/gnome/extensions/update-extensions.py
+++ b/pkgs/desktops/gnome/extensions/update-extensions.py
@@ -35,7 +35,7 @@ supported_versions = {
 }
 
 # shell versions that we want to put into the gnomeExtensions attr set
-versions_to_merge = ["45", "46", "47"]
+versions_to_merge = ["46", "47", "48"]
 
 # Some type alias to increase readability of complex compound types
 PackageName = str
