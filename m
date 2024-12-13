From: "Ember 'n0emis' Keske" <git@n0emis.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove n0emis as direct maintainer
Date: Fri, 13 Dec 2024 21:16:53 +0000
Message-ID: <365023.patch.601504d994b8@nixpkgs.nixlore.dev>
In-Reply-To: <365023@nixpkgs.nixlore.dev>
References: <365023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365023/commits/601504d994b87c85e73c01acbbba1e30722ad701
X-GitHub-Login: n0emis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/grocy.nix                       | 2 +-
 nixos/tests/web-apps/netbox.nix                                 | 1 -
 nixos/tests/zammad.nix                                          | 1 -
 pkgs/by-name/gr/grocy/package.nix                               | 2 +-
 pkgs/by-name/ne/netbox_4_0/package.nix                          | 1 -
 pkgs/by-name/ne/netbox_4_1/package.nix                          | 1 -
 pkgs/by-name/za/zammad/package.nix                              | 1 -
 pkgs/by-name/za/zammad/update.nix                               | 2 +-
 .../python-modules/social-auth-app-django/default.nix           | 2 +-
 pkgs/development/python-modules/social-auth-core/default.nix    | 2 +-
 pkgs/servers/web-apps/netbox/default.nix                        | 1 -
 11 files changed, 5 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
index a15da9d7c5de..23e5844e1761 100644
--- a/nixos/modules/services/web-apps/grocy.nix
+++ b/nixos/modules/services/web-apps/grocy.nix
@@ -211,7 +211,7 @@ in
   };
 
   meta = {
-    maintainers = with maintainers; [ n0emis ];
+    maintainers = with maintainers; [ ];
     doc = ./grocy.md;
   };
 }
diff --git a/nixos/tests/web-apps/netbox.nix b/nixos/tests/web-apps/netbox.nix
index 3aee8d964844..bc3fec264543 100644
--- a/nixos/tests/web-apps/netbox.nix
+++ b/nixos/tests/web-apps/netbox.nix
@@ -22,7 +22,6 @@ import ../make-test-python.nix (
     meta = with lib.maintainers; {
       maintainers = [
         minijackson
-        n0emis
       ];
     };
 
diff --git a/nixos/tests/zammad.nix b/nixos/tests/zammad.nix
index 47255500fd3a..cbdd94485e90 100644
--- a/nixos/tests/zammad.nix
+++ b/nixos/tests/zammad.nix
@@ -6,7 +6,6 @@ import ./make-test-python.nix (
 
     meta.maintainers = with lib.maintainers; [
       taeer
-      n0emis
       netali
     ];
 
diff --git a/pkgs/by-name/gr/grocy/package.nix b/pkgs/by-name/gr/grocy/package.nix
index a7473e1c0986..0638854cf74d 100644
--- a/pkgs/by-name/gr/grocy/package.nix
+++ b/pkgs/by-name/gr/grocy/package.nix
@@ -65,7 +65,7 @@ php.buildComposerProject (finalAttrs: {
 
   meta = with lib; {
     license = licenses.mit;
-    maintainers = with maintainers; [ n0emis ];
+    maintainers = with maintainers; [ ];
     description = "ERP beyond your fridge - grocy is a web-based self-hosted groceries & household management solution for your home";
     homepage = "https://grocy.info/";
   };
diff --git a/pkgs/by-name/ne/netbox_4_0/package.nix b/pkgs/by-name/ne/netbox_4_0/package.nix
index 81b05c2679d6..91d9a58743b0 100644
--- a/pkgs/by-name/ne/netbox_4_0/package.nix
+++ b/pkgs/by-name/ne/netbox_4_0/package.nix
@@ -122,7 +122,6 @@ py.pkgs.buildPythonApplication rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       minijackson
-      n0emis
       raitobezarius
     ];
     knownVulnerabilities = [
diff --git a/pkgs/by-name/ne/netbox_4_1/package.nix b/pkgs/by-name/ne/netbox_4_1/package.nix
index be5b53042793..1f36b12dc24d 100644
--- a/pkgs/by-name/ne/netbox_4_1/package.nix
+++ b/pkgs/by-name/ne/netbox_4_1/package.nix
@@ -126,7 +126,6 @@ py.pkgs.buildPythonApplication rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       minijackson
-      n0emis
       raitobezarius
     ];
   };
diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index bf22b4b631cd..0eabb701977a 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -159,7 +159,6 @@ stdenvNoCC.mkDerivation {
       "aarch64-linux"
     ];
     maintainers = with maintainers; [
-      n0emis
       taeer
       netali
     ];
diff --git a/pkgs/by-name/za/zammad/update.nix b/pkgs/by-name/za/zammad/update.nix
index b6c0771596b6..a0c436566f75 100644
--- a/pkgs/by-name/za/zammad/update.nix
+++ b/pkgs/by-name/za/zammad/update.nix
@@ -33,7 +33,7 @@ stdenvNoCC.mkDerivation rec {
   ];
 
   meta = {
-    maintainers = with lib.maintainers; [ n0emis ];
+    maintainers = with lib.maintainers; [ ];
     description = "Utility to generate Nix expressions for Zammad's dependencies";
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/development/python-modules/social-auth-app-django/default.nix b/pkgs/development/python-modules/social-auth-app-django/default.nix
index a366853ded7a..49c001503cc1 100644
--- a/pkgs/development/python-modules/social-auth-app-django/default.nix
+++ b/pkgs/development/python-modules/social-auth-app-django/default.nix
@@ -37,6 +37,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/python-social-auth/social-app-django";
     changelog = "https://github.com/python-social-auth/social-app-django/blob/${version}/CHANGELOG.md";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ n0emis ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/social-auth-core/default.nix b/pkgs/development/python-modules/social-auth-core/default.nix
index b2641bed1e7f..c3610115a473 100644
--- a/pkgs/development/python-modules/social-auth-core/default.nix
+++ b/pkgs/development/python-modules/social-auth-core/default.nix
@@ -75,6 +75,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/python-social-auth/social-core";
     changelog = "https://github.com/python-social-auth/social-core/blob/${version}/CHANGELOG.md";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ n0emis ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/servers/web-apps/netbox/default.nix b/pkgs/servers/web-apps/netbox/default.nix
index d494d128e5b0..2423e962624a 100644
--- a/pkgs/servers/web-apps/netbox/default.nix
+++ b/pkgs/servers/web-apps/netbox/default.nix
@@ -18,7 +18,6 @@ in
 
     maintainers = with lib.maintainers; [
       minijackson
-      n0emis
       raitobezarius
     ];
     eol = true;
