From: "Chris Pick" <chris@chrispick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/macos-builder add cores and hostAddress options
Date: Tue, 19 Mar 2024 17:28:17 +0000
Message-ID: <297229.patch.439419a530af@nixpkgs.nixlore.dev>
In-Reply-To: <297229@nixpkgs.nixlore.dev>
References: <297229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297229/commits/439419a530af305940a8c5e139fe37c35378dab8
X-GitHub-Login: cpick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow the builder to use more than one of the host's CPUs.

Support binding to a particular IP on the host.  For example, binding to
"127.0.0.1" will prevent the builder from accepting connections from
outside localhost.
---
 nixos/modules/profiles/macos-builder.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
index 6c2602881d6b..3d688a3c84ce 100644
--- a/nixos/modules/profiles/macos-builder.nix
+++ b/nixos/modules/profiles/macos-builder.nix
@@ -40,6 +40,12 @@ in
       example = 8192;
       description = "The runner's memory in MB";
     };
+    cores = mkOption {
+      default = 1;
+      type = types.int;
+      example = 4;
+      description = "The runner's number of CPU cores";
+    };
     min-free = mkOption {
       default = 1024 * 1024 * 1024;
       type = types.int;
@@ -67,6 +73,14 @@ in
          as part of a flake will need to be set to a non read-only filesystem.
        '';
     };
+    hostAddress = mkOption {
+      default = "";
+      type = types.str;
+      example = "127.0.0.1";
+      description = ''
+        The localhost host IPv4 address to bind to and forward TCP to the guest.
+      '';
+    };
     hostPort = mkOption {
       default = 31022;
       type = types.int;
@@ -222,8 +236,10 @@ in
 
       memorySize = cfg.memorySize;
 
+      cores = cfg.cores;
+
       forwardPorts = [
-        { from = "host"; guest.port = 22; host.port = cfg.hostPort; }
+        { from = "host"; guest.port = 22; host.address = cfg.hostAddress; host.port = cfg.hostPort; }
       ];
 
       # Disable graphics for the builder since users will likely want to run it
