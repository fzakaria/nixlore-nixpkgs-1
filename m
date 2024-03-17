From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] test: Accept streamNixShellImage reliance on internals for now
Date: Sun, 17 Mar 2024 21:58:34 +0000
Message-ID: <296769.patch.b5666e971fcf@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769/commits/b5666e971fcf1bc8716fde414b72e291825c3fd6
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/examples.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index 683c8255ca05..8e742b87623b 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -27,6 +27,14 @@ let
   };
   evalMinimalConfig = module: nixosLib.evalModules { modules = [ module ]; };
 
+  # TODO: Base this on `devShell` attribute provided by the package, instead
+  #       of prying the internals.
+  #       Context: https://github.com/NixOS/nix/issues/7501
+  getGuts = drvPkg: drvPkg // {
+    inherit (drvPkg.internals) drvAttrs;
+    outputs = drvPkg.internals.setup.outputs or [ "out" ];
+  };
+
   nginxArguments =
     let
       nginxPort = "80";
@@ -673,7 +681,7 @@ rec {
     fakeRootCommands = ''
       mkdir -p ./home/alice
       chown 1000 ./home/alice
-      ln -s ${
+      ln -s ${getGuts (
         pkgs.hello.overrideAttrs (
           finalAttrs: prevAttrs: {
             # A unique `hello` to make sure that it isn't included via another mechanism by accident.
@@ -687,7 +695,7 @@ rec {
             };
           }
         )
-      } ./hello
+      )} ./hello
     '';
   };
 
@@ -869,7 +877,7 @@ rec {
   nix-shell-basic = streamNixShellImage {
     name = "nix-shell-basic";
     tag = "latest";
-    drv = pkgs.hello;
+    drv = getGuts pkgs.hello;
   };
 
   nix-shell-hook = streamNixShellImage {
@@ -972,7 +980,7 @@ rec {
   nix-shell-build-derivation = streamNixShellImage {
     name = "nix-shell-build-derivation";
     tag = "latest";
-    drv = pkgs.hello;
+    drv = getGuts pkgs.hello;
     run = ''
       buildDerivation
       $out/bin/hello
