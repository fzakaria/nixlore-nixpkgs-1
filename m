From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fahclient: fix fhsenv version
Date: Sun, 08 Dec 2024 11:07:59 +0000
Message-ID: <363163.patch.cb6040d61d9f@nixpkgs.nixlore.dev>
In-Reply-To: <363163@nixpkgs.nixlore.dev>
References: <363163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363163/commits/cb6040d61d9f28cd778c3ec572912456d4d3213f
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/science/misc/foldingathome/client.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/science/misc/foldingathome/client.nix b/pkgs/applications/science/misc/foldingathome/client.nix
index 15dbdf169e53..fa84e66405d4 100644
--- a/pkgs/applications/science/misc/foldingathome/client.nix
+++ b/pkgs/applications/science/misc/foldingathome/client.nix
@@ -13,6 +13,7 @@
 , extraPkgs ? [ ]
 }:
 let
+  pname = "fah-client";
   version = "8.3.18";
 
   cbangSrc = fetchFromGitHub {
@@ -23,8 +24,7 @@ let
   };
 
   fah-client = stdenv.mkDerivation {
-    pname = "fah-client";
-    inherit version;
+    inherit pname version;
 
     src = fetchFromGitHub {
       owner = "FoldingAtHome";
@@ -66,16 +66,12 @@ let
   };
 in
 buildFHSEnv {
-  name = fah-client.name;
+  inherit pname version;
 
   targetPkgs = _: [ fah-client ocl-icd zlib expat ] ++ extraPkgs;
 
   runScript = "/bin/fah-client";
 
-  extraInstallCommands = ''
-    mv $out/bin/$name $out/bin/fah-client
-  '';
-
   meta = {
     description = "Folding@home client";
     homepage = "https://foldingathome.org/";
