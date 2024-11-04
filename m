From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tracee: nixfmt
Date: Mon, 04 Nov 2024 01:17:41 +0000
Message-ID: <353550.patch.b8df0293b6b0@nixpkgs.nixlore.dev>
In-Reply-To: <353550@nixpkgs.nixlore.dev>
References: <353550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353550/commits/b8df0293b6b008285db0fd528606ffd43cf6b088
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracee/integration-tests.nix | 32 ++++++-----
 pkgs/by-name/tr/tracee/package.nix           | 58 +++++++++++++-------
 2 files changed, 57 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/tr/tracee/integration-tests.nix b/pkgs/by-name/tr/tracee/integration-tests.nix
index fd3feb69f564..b83fb189cabf 100644
--- a/pkgs/by-name/tr/tracee/integration-tests.nix
+++ b/pkgs/by-name/tr/tracee/integration-tests.nix
@@ -1,18 +1,24 @@
-{ lib, tracee, makeWrapper }:
+{
+  lib,
+  tracee,
+  makeWrapper,
+}:
 tracee.overrideAttrs (oa: {
   pname = oa.pname + "-integration";
-  postPatch = oa.postPatch or "" + ''
-    # fix the test to look at nixos paths for running programs
-      # --replace-fail '"integration.tes"' '"tracee-integrat"' \
-    substituteInPlace tests/integration/event_filters_test.go \
-      --replace-fail "exec=/usr/bin/dockerd" "comm=dockerd" \
-      --replace-fail "exec=/usr/bin" "exec=/tmp/testdir" \
-      --replace-fail "/usr/bin/tee" "tee" \
-      --replace-fail "/usr/bin" "/run/current-system/sw/bin" \
-      --replace-fail 'syscallerAbsPath := filepath.Join("..", "..", "dist", "syscaller")' "syscallerAbsPath := filepath.Join(\"$out/bin/syscaller\")"
-    substituteInPlace tests/integration/exec_test.go \
-      --replace-fail "/usr/bin" "/run/current-system/sw/bin"
-  '';
+  postPatch =
+    oa.postPatch or ""
+    + ''
+      # fix the test to look at nixos paths for running programs
+        # --replace-fail '"integration.tes"' '"tracee-integrat"' \
+      substituteInPlace tests/integration/event_filters_test.go \
+        --replace-fail "exec=/usr/bin/dockerd" "comm=dockerd" \
+        --replace-fail "exec=/usr/bin" "exec=/tmp/testdir" \
+        --replace-fail "/usr/bin/tee" "tee" \
+        --replace-fail "/usr/bin" "/run/current-system/sw/bin" \
+        --replace-fail 'syscallerAbsPath := filepath.Join("..", "..", "dist", "syscaller")' "syscallerAbsPath := filepath.Join(\"$out/bin/syscaller\")"
+      substituteInPlace tests/integration/exec_test.go \
+        --replace-fail "/usr/bin" "/run/current-system/sw/bin"
+    '';
   nativeBuildInputs = oa.nativeBuildInputs or [ ] ++ [ makeWrapper ];
   buildPhase = ''
     runHook preBuild
diff --git a/pkgs/by-name/tr/tracee/package.nix b/pkgs/by-name/tr/tracee/package.nix
index 315ec08116af..fb0504f56ee3 100644
--- a/pkgs/by-name/tr/tracee/package.nix
+++ b/pkgs/by-name/tr/tracee/package.nix
@@ -1,18 +1,19 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-
-, clang
-, pkg-config
-
-, zlib
-, elfutils
-, libbpf
-
-, nixosTests
-, testers
-, tracee
-, makeWrapper
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+
+  clang,
+  pkg-config,
+
+  zlib,
+  elfutils,
+  libbpf,
+
+  nixosTests,
+  testers,
+  tracee,
+  makeWrapper,
 }:
 
 buildGoModule rec {
@@ -40,8 +41,15 @@ buildGoModule rec {
   # needed to build bpf libs
   hardeningDisable = [ "stackprotector" ];
 
-  nativeBuildInputs = [ pkg-config clang ];
-  buildInputs = [ elfutils libbpf zlib ];
+  nativeBuildInputs = [
+    pkg-config
+    clang
+  ];
+  buildInputs = [
+    elfutils
+    libbpf
+    zlib
+  ];
 
   makeFlags = [
     "VERSION=v${version}"
@@ -62,7 +70,11 @@ buildGoModule rec {
   # see passthru.tests.integration
   doCheck = false;
 
-  outputs = [ "out" "lib" "share" ];
+  outputs = [
+    "out"
+    "lib"
+    "share"
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -105,7 +117,13 @@ buildGoModule rec {
       gpl2Plus
     ];
     maintainers = with maintainers; [ jk ];
-    platforms = [ "x86_64-linux" "aarch64-linux" ];
-    outputsToInstall = [ "out" "share" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    outputsToInstall = [
+      "out"
+      "share"
+    ];
   };
 }
