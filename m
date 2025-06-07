From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bind: add an "extraArgs" option
Date: Sat, 07 Jun 2025 19:09:05 +0000
Message-ID: <414825.patch.fc3f28efda85@nixpkgs.nixlore.dev>
In-Reply-To: <414825@nixpkgs.nixlore.dev>
References: <414825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414825/commits/fc3f28efda8519a14c26e89cc7dfa2fc18e2657e
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index c53e13713f5f..70884ad52948 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -249,6 +249,14 @@ in
         };
       };
 
+      extraArgs = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [ ];
+        description = ''
+          Extra command line arguments to pass to the service.
+        '';
+      };
+
       extraConfig = lib.mkOption {
         type = lib.types.lines;
         default = "";
@@ -315,7 +323,17 @@ in
 
       serviceConfig = {
         Type = "forking"; # Set type to forking, see https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=900788
-        ExecStart = "${bindPkg.out}/sbin/named ${lib.optionalString cfg.ipv4Only "-4"} -c ${cfg.configFile}";
+        ExecStart = lib.escapeShellArgs (
+          [
+            "${bindPkg.out}/sbin/named"
+            "-c"
+            cfg.configFile
+          ]
+          ++ lib.optionals cfg.ipv4Only [
+            "-4"
+          ]
+          ++ cfg.extraArgs
+        );
         ExecReload = "${bindPkg.out}/sbin/rndc -k '/etc/bind/rndc.key' reload";
         ExecStop = "${bindPkg.out}/sbin/rndc -k '/etc/bind/rndc.key' stop";
         User = bindUser;
