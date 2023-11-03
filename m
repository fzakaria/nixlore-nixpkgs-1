From: "Ben Ford" <ben@missionctrl.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add stenv.cc.cc.lib to fix loading shared libraries: libstdc++.so.6
Date: Fri, 03 Nov 2023 17:11:01 +0000
Message-ID: <265275.patch.cb87821362ee@nixpkgs.nixlore.dev>
In-Reply-To: <265275@nixpkgs.nixlore.dev>
References: <265275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265275/commits/cb87821362eead0560a2a497a89018233c59e117
X-GitHub-Login: commandodev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/windmill/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/windmill/default.nix b/pkgs/servers/windmill/default.nix
index 6b822ade08b6..82636683c30e 100644
--- a/pkgs/servers/windmill/default.nix
+++ b/pkgs/servers/windmill/default.nix
@@ -1,6 +1,7 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
+, autoPatchelfHook
 , buildNpmPackage
 , bash
 , cmake
@@ -98,6 +99,8 @@ rustPlatform.buildRustPackage {
     };
   };
 
+  autoPatchelfIgnoreMissingDeps = true;
+
   patches = [
     ./swagger-cli.patch
     ./run.go.config.proto.patch
@@ -120,6 +123,7 @@ rustPlatform.buildRustPackage {
     openssl
     rustfmt
     lld
+    stdenv.cc.cc.lib
   ];
 
   nativeBuildInputs = [
@@ -127,6 +131,7 @@ rustPlatform.buildRustPackage {
     makeWrapper
     swagger-cli
     cmake # for libz-ng-sys crate
+    autoPatchelfHook
   ];
 
   preBuild = ''
@@ -148,6 +153,7 @@ rustPlatform.buildRustPackage {
 
     wrapProgram "$out/bin/windmill" \
       --prefix PATH : ${lib.makeBinPath [go pythonEnv deno nsjail bash]} \
+      --prefix LD_LIBRARY_PATH : "${stdenv.cc.cc.lib}/lib" \
       --set PYTHON_PATH "${pythonEnv}/bin/python3" \
       --set GO_PATH "${go}/bin/go" \
       --set DENO_PATH "${deno}/bin/deno" \
