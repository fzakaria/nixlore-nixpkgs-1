From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/userborn: fix setting hostPlatform
Date: Sun, 02 Feb 2025 21:33:29 +0000
Message-ID: <378940.patch.713e0478a61d@nixpkgs.nixlore.dev>
In-Reply-To: <378940@nixpkgs.nixlore.dev>
References: <378940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378940/commits/713e0478a61d23a63aecfd6e698ca0cc92cc9003
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/userborn-immutable-etc.nix   | 6 +++---
 nixos/tests/userborn-immutable-users.nix | 6 +++---
 nixos/tests/userborn-mutable-etc.nix     | 6 +++---
 nixos/tests/userborn-mutable-users.nix   | 6 +++---
 4 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/userborn-immutable-etc.nix b/nixos/tests/userborn-immutable-etc.nix
index e95fba23063b..68c521b19148 100644
--- a/nixos/tests/userborn-immutable-etc.nix
+++ b/nixos/tests/userborn-immutable-etc.nix
@@ -20,7 +20,7 @@ in
   meta.maintainers = with lib.maintainers; [ nikstur ];
 
   nodes.machine =
-    { config, ... }:
+    { pkgs, ... }:
     {
       imports = [ common ];
 
@@ -36,8 +36,8 @@ in
       specialisation.new-generation = {
         inheritParentConfig = false;
         configuration = {
-          nixpkgs = {
-            inherit (config.nixpkgs) hostPlatform;
+          nixpkgs.hostPlatform = {
+            inherit (pkgs.stdenv.hostPlatform) system;
           };
           imports = [ common ];
 
diff --git a/nixos/tests/userborn-immutable-users.nix b/nixos/tests/userborn-immutable-users.nix
index 887d2d312eb7..c7a8176a00c1 100644
--- a/nixos/tests/userborn-immutable-users.nix
+++ b/nixos/tests/userborn-immutable-users.nix
@@ -16,7 +16,7 @@ in
   meta.maintainers = with lib.maintainers; [ nikstur ];
 
   nodes.machine =
-    { config, ... }:
+    { pkgs, ... }:
     {
       imports = [ common ];
 
@@ -32,8 +32,8 @@ in
       specialisation.new-generation = {
         inheritParentConfig = false;
         configuration = {
-          nixpkgs = {
-            inherit (config.nixpkgs) hostPlatform;
+          nixpkgs.hostPlatform = {
+            inherit (pkgs.stdenv.hostPlatform) system;
           };
           imports = [ common ];
 
diff --git a/nixos/tests/userborn-mutable-etc.nix b/nixos/tests/userborn-mutable-etc.nix
index 6199b84ce71d..0f82c003f94c 100644
--- a/nixos/tests/userborn-mutable-etc.nix
+++ b/nixos/tests/userborn-mutable-etc.nix
@@ -20,7 +20,7 @@ in
   meta.maintainers = with lib.maintainers; [ nikstur ];
 
   nodes.machine =
-    { config, ... }:
+    { pkgs, ... }:
     {
       imports = [ common ];
 
@@ -36,8 +36,8 @@ in
       specialisation.new-generation = {
         inheritParentConfig = false;
         configuration = {
-          nixpkgs = {
-            inherit (config.nixpkgs) hostPlatform;
+          nixpkgs.hostPlatform = {
+            inherit (pkgs.stdenv.hostPlatform) system;
           };
           imports = [ common ];
 
diff --git a/nixos/tests/userborn-mutable-users.nix b/nixos/tests/userborn-mutable-users.nix
index e2b9c3df4953..fd256425556c 100644
--- a/nixos/tests/userborn-mutable-users.nix
+++ b/nixos/tests/userborn-mutable-users.nix
@@ -16,7 +16,7 @@ in
   meta.maintainers = with lib.maintainers; [ nikstur ];
 
   nodes.machine =
-    { config, ... }:
+    { pkgs, ... }:
     {
       imports = [ common ];
 
@@ -33,8 +33,8 @@ in
       specialisation.new-generation = {
         inheritParentConfig = false;
         configuration = {
-          nixpkgs = {
-            inherit (config.nixpkgs) hostPlatform;
+          nixpkgs.hostPlatform = {
+            inherit (pkgs.stdenv.hostPlatform) system;
           };
           imports = [ common ];
 
