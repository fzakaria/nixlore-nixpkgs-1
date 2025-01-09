From: "Lukas Mertens" <git@lukas-mertens.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nexus: fix missing jdk opts for java 17
Date: Thu, 09 Jan 2025 20:59:20 +0000
Message-ID: <372484.patch.fb5630908df6@nixpkgs.nixlore.dev>
In-Reply-To: <372484@nixpkgs.nixlore.dev>
References: <372484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372484/commits/fb5630908df69463dad185c6be1844e2ae36bd18
X-GitHub-Login: lukas-mertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nexus.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/services/web-apps/nexus.nix b/nixos/modules/services/web-apps/nexus.nix
index 1948e23aeb45..ecae9b2a31bc 100644
--- a/nixos/modules/services/web-apps/nexus.nix
+++ b/nixos/modules/services/web-apps/nexus.nix
@@ -93,6 +93,22 @@ in
           for further information.
         '';
       };
+
+      jdkOpts = mkOption {
+        type = types.lines;
+        default = ''
+            --add-opens=java.base/java.util=ALL-UNNAMED
+            --add-opens=java.base/java.net=ALL-UNNAMED
+        '';
+        defaultText = literalExpression ''
+          '''
+            --add-opens=java.base/java.util=ALL-UNNAMED
+            --add-opens=java.base/java.net=ALL-UNNAMED
+          '''
+        '';
+
+        description = '' Options passed to JDK_JAVA_OPTIONS'';
+      };
     };
   };
 
@@ -118,6 +134,7 @@ in
 
         INSTALL4J_JAVA_HOME = cfg.jdkPackage;
         VM_OPTS_FILE = pkgs.writeText "nexus.vmoptions" cfg.jvmOpts;
+        JDK_JAVA_OPTIONS = cfg.jdkOpts;
       };
 
       preStart = ''
