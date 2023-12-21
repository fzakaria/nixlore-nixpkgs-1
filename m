From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/btrbk: Fix adding stream_compression tool
Date: Thu, 21 Dec 2023 15:40:04 +0000
Message-ID: <275847.patch.37ad71991eca@nixpkgs.nixlore.dev>
In-Reply-To: <275847@nixpkgs.nixlore.dev>
References: <275847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275847/commits/37ad71991eca96d2910812510a4b9f704e43a10c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/btrbk-doas.nix | 7 ++++---
 nixos/tests/btrbk.nix      | 6 ++++--
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/btrbk-doas.nix b/nixos/tests/btrbk-doas.nix
index 1e3f8d56addb..c3d0970ff28b 100644
--- a/nixos/tests/btrbk-doas.nix
+++ b/nixos/tests/btrbk-doas.nix
@@ -29,7 +29,6 @@ import ./make-test-python.nix ({ pkgs, ... }:
         # don't do it with real ssh keys.
         environment.etc."btrbk_key".text = privateKey;
         services.btrbk = {
-          extraPackages = [ pkgs.lz4 ];
           instances = {
             remote = {
               onCalendar = "minutely";
@@ -53,14 +52,16 @@ import ./make-test-python.nix ({ pkgs, ... }:
       main = { ... }: {
         security.sudo.enable = false;
         security.doas.enable = true;
-        environment.systemPackages = with pkgs; [ btrfs-progs ];
+        environment.systemPackages = with pkgs; [
+          btrfs-progs
+          lz4
+        ];
         services.openssh = {
           enable = true;
           passwordAuthentication = false;
           kbdInteractiveAuthentication = false;
         };
         services.btrbk = {
-          extraPackages = [ pkgs.lz4 ];
           sshAccess = [
             {
               key = publicKey;
diff --git a/nixos/tests/btrbk.nix b/nixos/tests/btrbk.nix
index 403c9595530d..1126082a2b21 100644
--- a/nixos/tests/btrbk.nix
+++ b/nixos/tests/btrbk.nix
@@ -48,7 +48,10 @@ import ./make-test-python.nix ({ pkgs, ... }:
       };
 
       main = { ... }: {
-        environment.systemPackages = with pkgs; [ btrfs-progs ];
+        environment.systemPackages = with pkgs; [
+          btrfs-progs
+          lz4
+        ];
         services.openssh = {
           enable = true;
           settings = {
@@ -57,7 +60,6 @@ import ./make-test-python.nix ({ pkgs, ... }:
           };
         };
         services.btrbk = {
-          extraPackages = [ pkgs.lz4 ];
           sshAccess = [
             {
               key = publicKey;
