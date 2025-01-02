From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/automx2: add `logLevel` option
Date: Thu, 02 Jan 2025 00:16:43 +0000
Message-ID: <370074.patch.36db89a76764@nixpkgs.nixlore.dev>
In-Reply-To: <370074@nixpkgs.nixlore.dev>
References: <370074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370074/commits/36db89a767642538994f99c24f2a18f0e454818e
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/automx2.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
index 39897e87f0d7..2ea00b6c12bd 100644
--- a/nixos/modules/services/mail/automx2.nix
+++ b/nixos/modules/services/mail/automx2.nix
@@ -138,6 +138,20 @@ in
           };
         };
       };
+
+      logLevel = lib.mkOption {
+        type = lib.types.enum [
+          "INFO"
+          "WARNING"
+          "DEBUG"
+          "ERROR"
+          "CRITICAL"
+        ];
+        default = "WARNING";
+        description = "Log level used for automx2 service.";
+        example = "DEBUG";
+      };
+
     };
   };
 
@@ -171,7 +185,7 @@ in
         Environment = [
           "AUTOMX2_CONF=${pkgs.writeText "automx2-conf" ''
             [automx2]
-            loglevel = WARNING
+            loglevel = ${cfg.logLevel}
             db_uri = sqlite:///:memory:
             proxy_count = 1
           ''}"
