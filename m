From: "Benedikt Hiemer" <ben.email@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/journald-remote: introduce new parameter 'address' to specify address to listen to
Date: Sat, 20 Jul 2024 13:17:29 +0000
Message-ID: <328660.patch.d390cc7ea6d5@nixpkgs.nixlore.dev>
In-Reply-To: <328660@nixpkgs.nixlore.dev>
References: <328660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328660/commits/d390cc7ea6d513a23c690ee5db9506596b1b7db6
X-GitHub-Login: benhiemer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/system/boot/systemd/journald-remote.nix  | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/journald-remote.nix b/nixos/modules/system/boot/systemd/journald-remote.nix
index 13674694c144..b40013f4375d 100644
--- a/nixos/modules/system/boot/systemd/journald-remote.nix
+++ b/nixos/modules/system/boot/systemd/journald-remote.nix
@@ -37,6 +37,14 @@ in
       '';
     };
 
+    address = lib.mkOption {
+      default = "[::]";
+      type = lib.types.str;
+      description = ''
+        The address to listen to.
+      '';
+    };
+
     port = lib.mkOption {
       default = 19532;
       type = lib.types.port;
@@ -144,9 +152,9 @@ in
     systemd.sockets.systemd-journal-remote = {
       wantedBy = [ "sockets.target" ];
       listenStreams = [
-        # Clear the default port
+        # Clear the default address and port
         ""
-        (toString cfg.port)
+        "${cfg.address}:${toString cfg.port}"
       ];
     };
 
