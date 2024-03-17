From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/72] stdenv/freebsd: Pass runtimeShell
Date: Sun, 17 Mar 2024 07:48:39 +0000
Message-ID: <296581.patch.2cb8c012fb4f@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/2cb8c012fb4f0bd33b4bc62639b9ddb7687992bb
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/freebsd/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index cd1902e191cc..0773f4ab98b8 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -168,6 +168,8 @@ in
         };
         stdenvNoCC = stdenvNoCC;
         libc = bootstrapLibs;
+        runtimeShell = "${bash}/bin/bash";
+        expand-response-params = "";
         propagateDoc = false;
         nativeTools = false;
         nativeLibc = false;
@@ -179,6 +181,8 @@ in
           inherit lib;
           stdenvNoCC = stdenvNoCC;
           name = "freebsd-boot-0-bintools";
+          runtimeShell = "${bash}/bin/bash";
+          expand-response-params = "";
           libc = bootstrapLibs;
           propagateDoc = false;
           nativeTools = false;
@@ -258,6 +262,8 @@ in
         name = "freebsd-boot-1-cc";
         inherit (prevStage.freebsd) libc;
         inherit (prevStage) gnugrep coreutils libcxx;
+        runtimeShell = "${prevStage.bashReal}/bin/bash";
+        expand-response-params = prevStage.expand-response-params;
         propagateDoc = false;
         nativeTools = false;
         nativeLibc = false;
@@ -276,6 +282,8 @@ in
           name = "freebsd-boot-1-bintools";
           inherit (prevStage.freebsd) libc;
           inherit (prevStage) gnugrep coreutils;
+          runtimeShell = "${prevStage.bashReal}/bin/bash";
+          expand-response-params = prevStage.expand-response-params;
           bintools = prevStage.binutils-unwrapped;
           propagateDoc = false;
           nativeTools = false;
@@ -350,6 +358,8 @@ in
         inherit (prevStage.freebsd) libc;
         inherit (prevStage) gnugrep coreutils;
         inherit (prevStage.llvmPackages) libcxx;
+        runtimeShell = "${prevStage.bashReal}/bin/bash";
+        expand-response-params = prevStage.expand-response-params;
         propagateDoc = false;
         nativeTools = false;
         nativeLibc = false;
