From: =?utf-8?q?Cl=C3=A9ment_DOUIN?= <clement.douin@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atf: add missing configure flags for cross builds
Date: Wed, 04 Jun 2025 20:02:13 +0000
Message-ID: <414036.patch.fd6bfb9f14eb@nixpkgs.nixlore.dev>
In-Reply-To: <414036@nixpkgs.nixlore.dev>
References: <414036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414036/commits/fd6bfb9f14ebe815b3e702a149a0ca84789b4b5c
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atf/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
index ced8145fa934..d760745602c9 100644
--- a/pkgs/by-name/at/atf/package.nix
+++ b/pkgs/by-name/at/atf/package.nix
@@ -6,6 +6,7 @@
   autoreconfHook,
   kyua,
   gitUpdater,
+  bash,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  buildInputs = lib.optional (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) bash;
+
   nativeBuildInputs = [ autoreconfHook ];
 
   enableParallelBuilding = true;
@@ -47,6 +50,16 @@ stdenv.mkDerivation (finalAttrs: {
     "CXXFLAGS=-std=c++14"
   ];
 
+  # Needed for cross compilation to avoid check errors:
+  # https://github.com/NixOS/nixpkgs/issues/413910
+  configureFlags = lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) [
+    "ATF_SHELL=${lib.getExe bash}"
+  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "kyua_cv_getopt_plus=yes"
+    "kyua_cv_attribute_noreturn=yes"
+    "kyua_cv_getcwd_works=yes"
+  ];
+
   doInstallCheck = true;
 
   nativeInstallCheckInputs = [
@@ -59,6 +72,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
+  postInstall = ''
+    HOST_PATH="$out/bin" patchShebangs --host "$out/bin" "$out/libexec"
+  '';
+
   passthru.updateScript = gitUpdater { rev-prefix = "atf-"; };
 
   __structuredAttrs = true;
