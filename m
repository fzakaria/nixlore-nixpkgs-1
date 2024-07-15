From: "Michael 'ASAP' Weinrich" <michael@a5ap.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] added mkCertScript to CSR gen/install
Date: Mon, 15 Jul 2024 22:26:59 +0000
Message-ID: <327498.patch.b472d17340cd@nixpkgs.nixlore.dev>
In-Reply-To: <327498@nixpkgs.nixlore.dev>
References: <327498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327498/commits/b472d17340cdd158a3a73bfad790aeb5820bc910
X-GitHub-Login: MadnessASAP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../certificates/specification/default.nix    | 36 +++++++++----------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/security/certificates/specification/default.nix b/nixos/modules/security/certificates/specification/default.nix
index 5ecf3bdc4ac4..89ae4597a97f 100644
--- a/nixos/modules/security/certificates/specification/default.nix
+++ b/nixos/modules/security/certificates/specification/default.nix
@@ -187,6 +187,15 @@ in
     let
       out = config.output;
       openssl = cmd: args: "${pkgs.openssl}/bin/${lib-cert.openssl.toShell cmd args}";
+      mkCertScript = subName: runtimeInputs: text:
+        let
+          fullName = "certificate-${name}-${subName}";
+          app = pkgs.writeShellApplication {
+            inherit runtimeInputs text;
+            name = fullName;
+          };
+        in
+        "${app}/bin/${fullName}";
     in
     {
       _module.args = { inherit lib-cert; };
@@ -233,22 +242,16 @@ in
           mkCSR =
             let
               cfgFile = out.openssl.configFile;
-              scriptName = "certificate-${name}-mkCSR";
-              text = openssl "req" {
+            in
+            mkCertScript "mkCSR"
+              [ pkgs.openssl ]
+              (openssl "req" {
                 config = cfgFile;
                 outform = "PEM";
                 batch = true;
                 new = true;
                 key = "/dev/stdin";
-              };
-              app = pkgs.writeShellApplication {
-                inherit text;
-                name = scriptName;
-                runtimeInputs = [ pkgs.openssl ];
-              };
-            in
-            "${app}/bin/${scriptName}";
-
+              });
           doInstall =
             let
               files = config.install;
@@ -268,7 +271,6 @@ in
                     compare = true;
                   }
                 } \"${src}\" ${escapeShellArg path}";
-              scriptName = "certificate-${name}-doInstall";
               text = concatLines (
                 [
                   ''
@@ -284,14 +286,10 @@ in
                 ++ (optional (files ? authority)
                   (install "$CA" files.authority))
               );
-              app = pkgs.writeShellApplication {
-                inherit text;
-                name = scriptName;
-                runtimeInputs = [ pkgs.openssl ];
-              };
             in
-            "${app}/bin/${scriptName}";
-
+            mkCertScript "doInstall"
+              [ pkgs.openssl ]
+              text;
         };
       };
     };
