From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrteTextFile, writeShellApplication: take passthru
Date: Thu, 21 Mar 2024 23:29:11 +0000
Message-ID: <297877.patch.2f573fac7b96@nixpkgs.nixlore.dev>
In-Reply-To: <297877@nixpkgs.nixlore.dev>
References: <297877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297877/commits/2f573fac7b964c1cda1876f7322bc3e92dab0f5c
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index d7438923a54b..92128ac0a4b3 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -91,6 +91,7 @@ rec {
     , destination ? ""
     , checkPhase ? ""
     , meta ? { }
+    , passthru ? { }
     , allowSubstitutes ? false
     , preferLocalBuild ? true
     , derivationArgs ? { }
@@ -107,6 +108,7 @@ rec {
           {
             mainProgram = lib.head matches;
           } // meta // derivationArgs.meta or {};
+        inherit passthru;
       } // removeAttrs derivationArgs [ "passAsFile" "meta" ])
       ''
         target=$out${lib.escapeShellArg destination}
@@ -210,6 +212,12 @@ rec {
          Type: AttrSet
        */
       runtimeEnv ? null,
+      /*
+         `stdenv.mkDerivation`'s `passthru` argument.
+
+         Type: AttrSet
+      */
+      passthru ? { },
       /*
          `stdenv.mkDerivation`'s `meta` argument.
 
@@ -253,7 +261,7 @@ rec {
       derivationArgs ? { },
     }:
     writeTextFile {
-      inherit name meta derivationArgs;
+      inherit name meta passthru derivationArgs;
       executable = true;
       destination = "/bin/${name}";
       allowSubstitutes = true;
