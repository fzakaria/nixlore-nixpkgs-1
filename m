From: "Malte Voos" <git@mal.tc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/soju: migrate to a static user
Date: Tue, 26 Nov 2024 00:48:13 +0000
Message-ID: <359163.patch.0c6a56598312@nixpkgs.nixlore.dev>
In-Reply-To: <359163@nixpkgs.nixlore.dev>
References: <359163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359163/commits/0c6a565983125f8233ca9974564af213f39d99b5
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it easy to give soju access to TLS certificates by adding the "soju"
user to the "acme" group. Closes #353554
---
 nixos/modules/services/networking/soju.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
index 808c708163b2..a3516dc14b20 100644
--- a/nixos/modules/services/networking/soju.nix
+++ b/nixos/modules/services/networking/soju.nix
@@ -132,13 +132,22 @@ in
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
       serviceConfig = {
-        DynamicUser = true;
-        Restart = "always";
         ExecStart = "${cfg.package}/bin/soju -config ${configFile}";
+        Restart = "always";
+        User = "soju";
+        Group = "soju";
         StateDirectory = "soju";
         RuntimeDirectory = "soju";
       };
     };
+
+    users = {
+      users.soju = {
+        isSystemUser = true;
+        group = "soju";
+      };
+      groups.soju = { };
+    };
   };
 
   meta.maintainers = with maintainers; [ malte-v ];
