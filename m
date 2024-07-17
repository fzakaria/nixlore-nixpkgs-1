From: "TheRealGramdalf" <gramdalftech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/pgadmin: don't assume creation of user
Date: Wed, 17 Jul 2024 22:30:52 +0000
Message-ID: <328042.patch.94cefc9b15e2@nixpkgs.nixlore.dev>
In-Reply-To: <328042@nixpkgs.nixlore.dev>
References: <328042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328042/commits/94cefc9b15e2f60c8aa7826cdbafd8c43caea24a
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/admin/pgadmin.nix | 47 +++++++++++++++++++-----
 1 file changed, 38 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
index 748929c59956..1d7fdc3d7da5 100644
--- a/nixos/modules/services/admin/pgadmin.nix
+++ b/nixos/modules/services/admin/pgadmin.nix
@@ -121,6 +121,33 @@ in
       type = pyType;
       default = { };
     };
+    user = mkOption {
+      default = "pgadmin";
+      type = str;
+      description = ''
+        Group under which pgadmin runs.
+
+        ::: {.note}
+        If left as the default value this user will automatically be created
+        on system activation, otherwise you are responsible for
+        ensuring the user exists before the pgadmin service starts.
+        :::
+      '';
+    };
+
+    group = mkOption {
+      default = "pgadmin";
+      type = str;
+      description = ''
+        Primary group under which pgadmin runs.
+
+        ::: {.note}
+        If left as the default value this group will automatically be created
+        on system activation, otherwise you are responsible for
+        ensuring the group exists before the pgadmin service starts.
+        :::
+      '';
+    };
   };
 
   config = mkIf (cfg.enable) {
@@ -182,8 +209,9 @@ in
       ];
 
       serviceConfig = {
-        User = "pgadmin";
-        DynamicUser = true;
+        User = cfg.user;
+        Group = cfg.group;
+        DynamicUser = mkIf (cfg.user == "pgadmin" && cfg.group == "pgadmin") true;
         LogsDirectory = "pgadmin";
         StateDirectory = "pgadmin";
         ExecStart = "${cfg.package}/bin/pgadmin4";
@@ -192,12 +220,13 @@ in
       };
     };
 
-    users.users.pgadmin = {
-      isSystemUser = true;
-      group = "pgadmin";
+    users.users = mkIf (cfg.user == "pgadmin") {
+      pgadmin = {
+        group = cfg.group;
+        isSystemUser = true;
+      };
     };
-
-    users.groups.pgadmin = { };
+    users.groups = mkIf (cfg.group == "pgadmin") { pgadmin = { }; };
 
     environment.etc."pgadmin/config_system.py" = {
       text = optionalString cfg.emailServer.enable ''
@@ -207,8 +236,8 @@ in
         MAIL_PASSWORD = pw
       '' + formatPy cfg.settings;
       mode = "0600";
-      user = "pgadmin";
-      group = "pgadmin";
+      user = cfg.user;
+      group = cfg.group;
     };
   };
 }
