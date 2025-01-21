From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] various: remove AndersonTorres from modules maintainership
Date: Tue, 21 Jan 2025 01:27:40 +0000
Message-ID: <375416.patch.bc8011450279@nixpkgs.nixlore.dev>
In-Reply-To: <375416@nixpkgs.nixlore.dev>
References: <375416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375416/commits/bc80114502791eede3c1bf037dc40c660f2c2cf1
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/cardboard.nix  | 2 +-
 nixos/modules/programs/wayland/labwc.nix      | 2 +-
 nixos/modules/services/networking/connman.nix | 2 +-
 nixos/modules/services/system/earlyoom.nix    | 2 +-
 nixos/modules/services/x11/xscreensaver.nix   | 1 -
 nixos/tests/earlyoom.nix                      | 1 -
 nixos/tests/xscreensaver.nix                  | 1 -
 7 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/programs/wayland/cardboard.nix b/nixos/modules/programs/wayland/cardboard.nix
index 5d05fc3d96bc..84fe878dc1f8 100644
--- a/nixos/modules/programs/wayland/cardboard.nix
+++ b/nixos/modules/programs/wayland/cardboard.nix
@@ -9,7 +9,7 @@ let
   cfg = config.programs.cardboard;
 in
 {
-  meta.maintainers = with lib.maintainers; [ AndersonTorres ];
+  meta.maintainers = with lib.maintainers; [ ];
 
   options.programs.cardboard = {
     enable = lib.mkEnableOption "cardboard";
diff --git a/nixos/modules/programs/wayland/labwc.nix b/nixos/modules/programs/wayland/labwc.nix
index 247b6b43a73f..abbcfad19c6e 100644
--- a/nixos/modules/programs/wayland/labwc.nix
+++ b/nixos/modules/programs/wayland/labwc.nix
@@ -9,7 +9,7 @@ let
   cfg = config.programs.labwc;
 in
 {
-  meta.maintainers = with lib.maintainers; [ AndersonTorres ];
+  meta.maintainers = with lib.maintainers; [ ];
 
   options.programs.labwc = {
     enable = lib.mkEnableOption "labwc";
diff --git a/nixos/modules/services/networking/connman.nix b/nixos/modules/services/networking/connman.nix
index 427b9c409c92..a59a494f6337 100644
--- a/nixos/modules/services/networking/connman.nix
+++ b/nixos/modules/services/networking/connman.nix
@@ -16,7 +16,7 @@ let
   enableIwd = cfg.wifi.backend == "iwd";
 in
 {
-  meta.maintainers = with lib.maintainers; [ AndersonTorres ];
+  meta.maintainers = with lib.maintainers; [ ];
 
   imports = [
     (lib.mkRenamedOptionModule [ "networking" "connman" ] [ "services" "connman" ])
diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index 532c8c75076f..b8fc71db0476 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -23,7 +23,7 @@ let
 in
 {
   meta = {
-    maintainers = with lib.maintainers; [ AndersonTorres ];
+    maintainers = with lib.maintainers; [ ];
   };
 
   options.services.earlyoom = {
diff --git a/nixos/modules/services/x11/xscreensaver.nix b/nixos/modules/services/x11/xscreensaver.nix
index 2e2853eb066e..3d9312e3e6b8 100644
--- a/nixos/modules/services/x11/xscreensaver.nix
+++ b/nixos/modules/services/x11/xscreensaver.nix
@@ -43,6 +43,5 @@ in
 
   meta.maintainers = with lib.maintainers; [
     vancluever
-    AndersonTorres
   ];
 }
diff --git a/nixos/tests/earlyoom.nix b/nixos/tests/earlyoom.nix
index 259fb5aa5d44..874634bb2229 100644
--- a/nixos/tests/earlyoom.nix
+++ b/nixos/tests/earlyoom.nix
@@ -5,7 +5,6 @@ import ./make-test-python.nix (
     meta = {
       maintainers = with lib.maintainers; [
         ncfavier
-        AndersonTorres
         oxalica
       ];
     };
diff --git a/nixos/tests/xscreensaver.nix b/nixos/tests/xscreensaver.nix
index 70eed6034498..a8ac81e08fd6 100644
--- a/nixos/tests/xscreensaver.nix
+++ b/nixos/tests/xscreensaver.nix
@@ -4,7 +4,6 @@ import ./make-test-python.nix (
     name = "pass-secret-service";
     meta.maintainers = with lib.maintainers; [
       vancluever
-      AndersonTorres
     ];
 
     nodes = {
