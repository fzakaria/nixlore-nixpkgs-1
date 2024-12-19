From: "Duncan Steele" <steeleduncan@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] objfw: add a passthru test
Date: Thu, 19 Dec 2024 10:21:11 +0000
Message-ID: <366484.patch.8b08f6a1022f@nixpkgs.nixlore.dev>
In-Reply-To: <366484@nixpkgs.nixlore.dev>
References: <366484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366484/commits/8b08f6a1022f148fd9407057aff43da5dbbd70dc
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/objfw/package.nix | 43 +++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
index cd29a1ab9fb8..6dd746184f35 100644
--- a/pkgs/by-name/ob/objfw/package.nix
+++ b/pkgs/by-name/ob/objfw/package.nix
@@ -5,6 +5,8 @@
   clangStdenv,
   fetchfossil,
   lib,
+  objfw,
+  writeTextDir,
 }:
 
 clangStdenv.mkDerivation (finalAttrs: {
@@ -30,6 +32,47 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  passthru.tests = {
+    build-hello-world = clangStdenv.mkDerivation {
+      name = "ObjFW test";
+      buildInputs = [ objfw ];
+
+      src = writeTextDir "helloworld.m" ''
+        #import <ObjFW/ObjFW.h>
+        int main() {
+          OFLog(@"Hello world from objc");
+          return 0;
+        }
+      '';
+
+      buildPhase = ''
+        runHook preBuild
+        clang -o testbinary \
+              -x objective-c -Xclang \
+              -fobjc-runtime=objfw \
+              -funwind-tables \
+              -fconstant-string-class=OFConstantString \
+              -Xclang -fno-constant-cfstrings \
+              helloworld.m \
+              -lobjfw -lobjfwrt
+        runHook postBuild
+      '';
+
+      checkPhase = ''
+        runHook preCheck
+        ./testbinary
+        runHook postCheck
+      '';
+      doCheck = true;
+
+      installPhase = ''
+        runHook preInstall
+        touch $out
+        runHook postInstall
+      '';
+    };
+  };
+
   meta = {
     description = "A portable framework for the Objective-C language";
     homepage = "https://objfw.nil.im";
