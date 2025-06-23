From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cupsd: create lpadmin group and add it SystemGroups
Date: Mon, 23 Jun 2025 11:39:29 +0000
Message-ID: <419233.patch.bd09794abe40@nixpkgs.nixlore.dev>
In-Reply-To: <419233@nixpkgs.nixlore.dev>
References: <419233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419233/commits/bd09794abe400b3ae6563d8f455cbc894804c8da
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful for giving users full admin permissions over printing.
---
 nixos/modules/services/printing/cupsd.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index a0932f131ec4..9e1ab0abef4b 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -71,7 +71,7 @@ let
     };
 
   cupsFilesFile = writeConf "cups-files.conf" ''
-    SystemGroup root wheel
+    SystemGroup root wheel lpadmin
 
     ServerBin ${bindir}/lib/cups
     DataDir ${bindir}/share/cups
@@ -361,10 +361,15 @@ in
 
   config = mkIf config.services.printing.enable {
 
-    users.users.cups = {
-      uid = config.ids.uids.cups;
-      group = "lp";
-      description = "CUPS printing services";
+    users = {
+      users.cups = {
+        uid = config.ids.uids.cups;
+        group = "lp";
+        description = "CUPS printing services";
+      };
+
+      # It seems that groups provided for `SystemGroup` must exist
+      groups.lpadmin = { };
     };
 
     # We need xdg-open (part of xdg-utils) for the desktop-file to proper open the users default-browser when opening "Manage Printing"
