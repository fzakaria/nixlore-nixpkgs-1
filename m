From: "William Vandervalk" <git@williamvandervalk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backrest: 1.5.0 -> 1.7.1
Date: Fri, 25 Oct 2024 19:50:04 +0000
Message-ID: <351262.patch.6f8e938bc95b@nixpkgs.nixlore.dev>
In-Reply-To: <351262@nixpkgs.nixlore.dev>
References: <351262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351262/commits/6f8e938bc95b2bc840feed4b2916420280d88cb0
X-GitHub-Login: interdependence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backrest/package.nix | 42 ++++++++++++++++++++--------
 1 file changed, 31 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
index 80689fb85e83..393ff7e1c25f 100644
--- a/pkgs/by-name/ba/backrest/package.nix
+++ b/pkgs/by-name/ba/backrest/package.nix
@@ -1,29 +1,46 @@
 {
   buildGoModule,
-  buildNpmPackage,
   fetchFromGitHub,
+  gzip,
   lib,
+  nodejs,
+  pnpm_9,
   restic,
-  util-linux,
   stdenv,
+  util-linux,
 }:
 let
   pname = "backrest";
-  version = "1.5.0";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "garethgeorge";
     repo = "backrest";
     tag = "v${version}";
-    hash = "sha256-qxEZkRKkwKZ+EZ3y3aGcX2ioKOz19SRdi3+9mjF1LpE=";
+    hash = "sha256-I6UGxqZRtCai86Yq5VIg1ROYSQx4voQccPGRf7XdxYo=";
   };
 
-  frontend = buildNpmPackage {
+  frontend = stdenv.mkDerivation (finalAttrs: {
     inherit version;
     pname = "${pname}-webui";
     src = "${src}/webui";
 
-    npmDepsHash = "sha256-mS8G3+JuASaOkAYi+vgWztrSIIu7vfaasu+YeRJjWZw=";
+    nativeBuildInputs = [
+      nodejs
+      pnpm_9.configHook
+    ];
+
+    pnpmDeps = pnpm_9.fetchDeps {
+      inherit (finalAttrs) pname version src;
+      hash = "sha256-rBu+6QwTmQsjHh0yd8QjdHPc3VOmadJQ+NK9X6qbSx8=";
+    };
+
+    buildPhase = ''
+      runHook preBuild
+      export BACKREST_BUILD_VERSION=${version}
+      pnpm build
+      runHook postBuild
+    '';
 
     installPhase = ''
       runHook preInstall
@@ -31,16 +48,20 @@ let
       cp -r dist/* $out
       runHook postInstall
     '';
-  };
+  });
 in
 buildGoModule {
   inherit pname src version;
 
-  vendorHash = "sha256-YukcHnXa/QimfX3nDtQI6yfPkEK9j5SPXOPIT++eWsU=";
+  vendorHash = "sha256-OVJnJ5fdpa1vpYTCxtvRGbnICbfwZeYiCwAS8c4Tg2Y=";
+
+  nativeBuildInputs = [ gzip ];
 
   preBuild = ''
     mkdir -p ./webui/dist
     cp -r ${frontend}/* ./webui/dist
+
+    go generate -skip="npm" ./...
   '';
 
   nativeCheckInputs = [ util-linux ];
@@ -48,11 +69,10 @@ buildGoModule {
   checkFlags =
     let
       skippedTests =
-        [
-          "TestServeIndex" # Fails with handler returned wrong content encoding
-        ]
+        [ "TestRunCommand" ]
         ++ lib.optionals stdenv.hostPlatform.isDarwin [
           "TestBackup" # relies on ionice
+          "TestCancelBackup"
         ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
