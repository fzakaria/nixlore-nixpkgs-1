From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stalwart-mail: use tmpfiles
Date: Tue, 17 Dec 2024 16:37:53 +0000
Message-ID: <365937.patch.3550a12e1fdb@nixpkgs.nixlore.dev>
In-Reply-To: <365937@nixpkgs.nixlore.dev>
References: <365937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365937/commits/3550a12e1fdbd4e5a2c6fc5556c86eaa707cb76d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/stalwart-mail.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
index 46c4bd7bf682..59c657ea0b56 100644
--- a/nixos/modules/services/mail/stalwart-mail.nix
+++ b/nixos/modules/services/mail/stalwart-mail.nix
@@ -121,16 +121,6 @@ in
           "network.target"
         ];
 
-        preStart =
-          if useLegacyStorage then
-            ''
-              mkdir -p ${dataDir}/data/blobs
-            ''
-          else
-            ''
-              mkdir -p ${dataDir}/db
-            '';
-
         serviceConfig = {
           ExecStart = [
             ""
@@ -183,6 +173,15 @@ in
           "${configFile}"
         ];
       };
+
+      tmpfiles.settings."stalwart-mail"."${dataDir}/${
+        if useLegacyStorage then "data/blobs" else "db"
+      }".d =
+        {
+          group = "stalwart-mail";
+          mode = "700";
+          user = "stalwart-mail";
+        };
     };
 
     # Make admin commands available in the shell
