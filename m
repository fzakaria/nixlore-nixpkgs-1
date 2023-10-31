From: "Lucas Bergman" <lucas@bergmans.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/unpoller: allow host paths for password files
Date: Tue, 31 Oct 2023 16:35:21 +0000
Message-ID: <264616.patch.7e8aa4e38db4@nixpkgs.nixlore.dev>
In-Reply-To: <264616@nixpkgs.nixlore.dev>
References: <264616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264616/commits/7e8aa4e38db402dfdface8de941a7509fdf1501c
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the current module, the type checker restricts password files to paths;
those are then coerced to strings (the resulting paths in the Nix store) and
plugged into the unpoller config file as `file://${s}`. This isn't
compatible with secret provisioning schemes (e.g. sops) that avoid having
secrets in the Nix store.

Just switching the type to str avoids the problem. Configs that use paths
will continue to work transparently via the coercion from path to str, and
users that prefer provisioning secrets to paths on the host can do so.
---
 .../modules/services/monitoring/unpoller.nix  | 27 ++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/monitoring/unpoller.nix b/nixos/modules/services/monitoring/unpoller.nix
index 557e2bff4c26..aee845427786 100644
--- a/nixos/modules/services/monitoring/unpoller.nix
+++ b/nixos/modules/services/monitoring/unpoller.nix
@@ -89,12 +89,15 @@ in {
         '';
       };
       pass = mkOption {
-        type = types.path;
+        type = types.str;
         default = pkgs.writeText "unpoller-influxdb-default.password" "unifipoller";
         defaultText = literalExpression "unpoller-influxdb-default.password";
         description = lib.mdDoc ''
-          Path of a file containing the password for influxdb.
-          This file needs to be readable by the unifi-poller user.
+          Path of a file containing the password for influxdb. This can be
+          either a string or a path. In the first case, it represents a path
+          on the host system; that file must be readable by the unifi-poller
+          user. In the second case, note that the password will be
+          world-readable in the Nix store.
         '';
         apply = v: "file://${v}";
       };
@@ -138,12 +141,15 @@ in {
         '';
       };
       pass = mkOption {
-        type = types.path;
+        type = types.str;
         default = pkgs.writeText "unpoller-loki-default.password" "";
         defaultText = "unpoller-influxdb-default.password";
         description = lib.mdDoc ''
-          Path of a file containing the password for Loki.
-          This file needs to be readable by the unifi-poller user.
+          Path of a file containing the password for Loki. This can be
+          either a string or a path. In the first case, it represents a path
+          on the host system; that file must be readable by the unifi-poller
+          user. In the second case, note that the password will be
+          world-readable in the Nix store.
         '';
         apply = v: "file://${v}";
       };
@@ -187,12 +193,15 @@ in {
           '';
         };
         pass = mkOption {
-          type = types.path;
+          type = types.str;
           default = pkgs.writeText "unpoller-unifi-default.password" "unifi";
           defaultText = literalExpression "unpoller-unifi-default.password";
           description = lib.mdDoc ''
-            Path of a file containing the password for the unifi service user.
-            This file needs to be readable by the unifi-poller user.
+            Path of a file containing the password for the Unifi service user.
+            This can be either a string or a path. In the first case, it
+            represents a path on the host system; that file must be readable
+            by the unifi-poller user. In the second case, note that the
+            password will be world-readable in the Nix store.
           '';
           apply = v: "file://${v}";
         };
