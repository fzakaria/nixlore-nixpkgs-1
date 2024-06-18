From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/filesystems: guard errors against eval failures
Date: Tue, 18 Jun 2024 18:25:51 +0000
Message-ID: <320846.patch.ea760b5995ab@nixpkgs.nixlore.dev>
In-Reply-To: <320846@nixpkgs.nixlore.dev>
References: <320846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320846/commits/ea760b5995ab9cf1fbda8f45606566fe866bb977
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These messages ought to be able to be printed even if the assertion condition is not encountered.
---
 nixos/modules/tasks/filesystems.nix | 31 +++++++++++++++++++----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index cd0ba98ef968..2e53e15599f8 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -321,22 +321,31 @@ in
       notAutoResizable = fs: fs.autoResize && !(builtins.elem fs.fsType resizableFSes);
     in [
       { assertion = ! (fileSystems' ? cycle);
-        message = "The ‘fileSystems’ option can't be topologically sorted: mountpoint dependency path ${ls " -> " fileSystems'.cycle} loops to ${ls ", " fileSystems'.loops}";
+        message =
+          if fileSystems' ? cycle then
+            "The ‘fileSystems’ option can't be topologically sorted: mountpoint dependency path ${ls " -> " fileSystems'.cycle} loops to ${ls ", " fileSystems'.loops}"
+          else
+            "The ‘fileSystems’ option can't be topologically sorted: there is a loop";
       }
       { assertion = ! (any notAutoResizable fileSystems);
-        message = let
-          fs = head (filter notAutoResizable fileSystems);
-        in ''
-          Mountpoint '${fs.mountPoint}': 'autoResize = true' is not supported for 'fsType = "${fs.fsType}"'
-          ${optionalString (fs.fsType == "auto") "fsType has to be explicitly set and"}
-          only the following support it: ${lib.concatStringsSep ", " resizableFSes}.
-        '';
+        message =
+          if any notAutoResizable fileSystems then
+            let
+              fs = head (filter notAutoResizable fileSystems);
+            in ''
+              Mountpoint '${fs.mountPoint}': 'autoResize = true' is not supported for 'fsType = "${fs.fsType}"'
+              ${optionalString (fs.fsType == "auto") "fsType has to be explicitly set and"}
+              only the following support it: ${lib.concatStringsSep ", " resizableFSes}.
+            ''
+          else
+            ''
+              `fileSystems.<name>.autoResize = true` is only supported for these filesystems:
+              ${lib.concatStringsSep ", " resizableFSes}
+            '';
       }
       {
         assertion = ! (any (fs: fs.formatOptions != null) fileSystems);
-        message = let
-          fs = head (filter (fs: fs.formatOptions != null) fileSystems);
-        in ''
+        message = ''
           'fileSystems.<name>.formatOptions' has been removed, since
           systemd-makefs does not support any way to provide formatting
           options.
