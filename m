From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] nixos/tests/gerrit: Drop dead hook to LFS plugin
Date: Wed, 16 Oct 2024 06:23:20 +0000
Message-ID: <348969.patch.5253fc005dc9@nixpkgs.nixlore.dev>
In-Reply-To: <348969@nixpkgs.nixlore.dev>
References: <348969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348969/commits/5253fc005dc9953a62b9d706b95b36b571077815
X-GitHub-Login: growler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The URL scheme for downloading plugins has changed a long time ago and
the used URL is dead. Gerrit only throws an error since it can't load
the plugin but it continues to boot. However, instead of maintaining
URLs to 3rdparty plugins, which end up dead anyway, just drop it. The
test should cover Gerrit and not 3rd party plugins.

Also, while on it, drop the setting `plugins.allowRemoteAdmin = true`
since it's not needed.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/tests/gerrit.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/nixos/tests/gerrit.nix b/nixos/tests/gerrit.nix
index 8ae9e89cf6b0..4630f9412948 100644
--- a/nixos/tests/gerrit.nix
+++ b/nixos/tests/gerrit.nix
@@ -1,12 +1,6 @@
 import ./make-test-python.nix ({ pkgs, ... }:
 
-let
-  lfs = pkgs.fetchurl {
-    url = "https://gerrit-ci.gerritforge.com/job/plugin-lfs-bazel-master/90/artifact/bazel-bin/plugins/lfs/lfs.jar";
-    sha256 = "023b0kd8djm3cn1lf1xl67yv3j12yl8bxccn42lkfmwxjwjfqw6h";
-  };
-
-in {
+{
   name = "gerrit";
 
   meta = with pkgs.lib.maintainers; {
@@ -25,12 +19,9 @@ in {
           listenAddress = "[::]:80";
           jvmHeapLimit = "1g";
 
-          plugins = [ lfs ];
           builtinPlugins = [ "hooks" "webhooks" ];
           settings = {
             gerrit.canonicalWebUrl = "http://server";
-            lfs.plugin = "lfs";
-            plugins.allowRemoteAdmin = true;
             sshd.listenAddress = "[::]:2222";
             sshd.advertisedAddress = "[::]:2222";
           };
