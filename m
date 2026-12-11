From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unar: 1.10.8 -> 1.10.8-unstable-2026-12-11
Date: Fri, 11 Dec 2026 23:28:31 +0000
Message-ID: <601085.patch.e084bfc40135@nixpkgs.nixlore.dev>
In-Reply-To: <601085@nixpkgs.nixlore.dev>
References: <601085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601085/commits/e084bfc4013525a73b6aef54ad9d89a81c083275
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/MacPaw/XADMaster/compare/v1.10.8...347adbcb3bd1936280afd99bc33d18e6bfe4837c

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/un/unar/package.nix | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unar/package.nix b/pkgs/by-name/un/unar/package.nix
index 61d550564e34..6afb5ba9ff11 100644
--- a/pkgs/by-name/un/unar/package.nix
+++ b/pkgs/by-name/un/unar/package.nix
@@ -6,6 +6,7 @@
   gnustep-base,
   icu,
   installShellFiles,
+  nix-update-script,
   runCommand,
   wavpack,
   xcbuildHook,
@@ -13,7 +14,7 @@
 }:
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "unar";
-  version = "1.10.8";
+  version = "1.10.8-unstable-2026-12-11";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,8 +22,8 @@ clangStdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "MacPaw";
     repo = "XADMaster";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-dmIyxpa3pq4ls4Grp0gy/6ZjcaA7rmobMn4h1inVgns=";
+    rev = "347adbcb3bd1936280afd99bc33d18e6bfe4837c";
+    hash = "sha256-bpKsVakFVdss1MB0kjx/L1lBZrqZJHLQccx0X1twQng=";
   };
 
   postPatch = ''
@@ -62,6 +63,18 @@ clangStdenv.mkDerivation (finalAttrs: {
     "AR=${clangStdenv.cc.targetPrefix}ar"
   ];
 
+  doCheck = clangStdenv.hostPlatform.isLinux;
+
+  checkPhase = ''
+    runHook preCheck
+
+    $CC -std=gnu99 -I. -fobjc-runtime=gnustep-2.0 -fconstant-string-class=NSConstantString \
+      CRC.m Tests/CRCFastRegression.m -o crc-fast-regression -lgnustep-base -lobjc
+    ./crc-fast-regression
+
+    runHook postCheck
+  '';
+
   installPhase = ''
     runHook preInstall
 
@@ -114,6 +127,15 @@ clangStdenv.mkDerivation (finalAttrs: {
       tag = "1.1";
       hash = "sha256-6X1HtXhRuRwBOq5TAtL1I/vBBZokZOXIQ+oaRFigtv8=";
     };
+    updateScript = nix-update-script {
+      extraArgs = [
+        # skip the stray "v" release tag
+        "--version-regex"
+        "v(\\d.*)"
+        "--version"
+        "branch"
+      ];
+    };
   };
 
   meta = {
