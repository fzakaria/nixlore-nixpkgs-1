From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] lima: remove additional guest agents
Date: Sun, 08 Jun 2025 19:21:34 +0000
Message-ID: <415093.patch.701f48bb8087@nixpkgs.nixlore.dev>
In-Reply-To: <415093@nixpkgs.nixlore.dev>
References: <415093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415093/commits/701f48bb80878d6f2dd71c67fe51e647eb4c6f1f
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We removed additional guest agents from the main `lima` package.
These agents were moved to the `lima-additional-guestagents` package
in the previous commit.

This change reduces the size of the `lima` package, similar to how
upstream distributes these agents. Upstream has extracted guest agents
since version v1.1.0, except for the host's architecture.
---
 doc/release-notes/rl-2511.section.md |  2 ++
 pkgs/by-name/li/lima/package.nix     | 40 +++++++++++++++++++++-------
 2 files changed, 32 insertions(+), 10 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 3da9113763be..28d6a1b0d16b 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -18,6 +18,8 @@
 - `base16-builder` node package has been removed due to lack of upstream maintenance.
 - `gentium` package now provides `Gentium-*.ttf` files, and not `GentiumPlus-*.ttf` files like before. The font identifiers `Gentium Plus*` are available in the `gentium-plus` package, and if you want to use the more recently updated package `gentium` [by sil](https://software.sil.org/gentium/), you should update your configuration files to use the `Gentium` font identifier.
 
+- `lima` package no longer includes guest agents except for the host's architecture; these are now in `lima-additional-guestagents` package. If your guest VM's architecture differs from your Lima host's, you should also install `lima-additional-guestagents`. See also [upstream issue](https://github.com/lima-vm/lima/issues/3563).
+
 ## Other Notable Changes {#sec-nixpkgs-release-25.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/li/lima/package.nix b/pkgs/by-name/li/lima/package.nix
index 971c8b13c331..5cd278697542 100644
--- a/pkgs/by-name/li/lima/package.nix
+++ b/pkgs/by-name/li/lima/package.nix
@@ -10,6 +10,8 @@
   nix-update-script,
   apple-sdk_15,
   writableTmpDirAsHomeHook,
+  findutils,
+  gzip,
 }:
 
 buildGoModule (finalAttrs: {
@@ -28,6 +30,9 @@ buildGoModule (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
     installShellFiles
+
+    # For checkPhase, and installPhase(required to build completion)
+    writableTmpDirAsHomeHook
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.sigtool ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
@@ -35,6 +40,9 @@ buildGoModule (finalAttrs: {
   postPatch = ''
     substituteInPlace Makefile \
       --replace-fail 'codesign -f -v --entitlements vz.entitlements -s -' 'codesign -f --entitlements vz.entitlements -s -'
+
+    substituteInPlace Makefile \
+      --replace-fail 'rm -rf _output vendor' 'rm -rf _output'
   '';
 
   # It attaches entitlements with codesign and strip removes those,
@@ -43,15 +51,10 @@ buildGoModule (finalAttrs: {
 
   buildPhase = ''
     runHook preBuild
-    make "VERSION=v${finalAttrs.version}" "CC=${stdenv.cc.targetPrefix}cc" binaries
+    make "VERSION=v${finalAttrs.version}" "CC=${stdenv.cc.targetPrefix}cc" native
     runHook postBuild
   '';
 
-  nativeCheckInputs = [
-    # Workaround for: could not create "/homeless-shelter/.lima/_config" directory: mkdir /homeless-shelter: permission denied
-    writableTmpDirAsHomeHook
-  ];
-
   installPhase =
     ''
       runHook preInstall
@@ -73,14 +76,31 @@ buildGoModule (finalAttrs: {
   nativeInstallCheckInputs = [
     # Workaround for: "panic: $HOME is not defined" at https://github.com/lima-vm/lima/blob/cb99e9f8d01ebb82d000c7912fcadcd87ec13ad5/pkg/limayaml/defaults.go#L53
     writableTmpDirAsHomeHook
+
+    findutils
+    gzip
   ];
   doInstallCheck = true;
 
   # Don't use versionCheckHook for this package until Env solutions like #403971 or #411609 are available on the master branch.
-  installCheckPhase = ''
-    [[ "$("$out/bin/limactl" --version | cut -d ' ' -f 3)" == "${finalAttrs.version}" ]]
-    USER=nix $out/bin/limactl validate templates/default.yaml
-  '';
+  installCheckPhase =
+    ''
+      runHook preInstallCheck
+
+      [[ "$("$out/bin/limactl" --version | cut -d ' ' -f 3)" == "${finalAttrs.version}" ]]
+      USER=nix $out/bin/limactl validate templates/default.yaml
+      [[ "$(find "$out/share" -type f -name 'lima-guestagent.Linux-*.gz' | wc -l)" -eq 1 ]]
+    ''
+    # This agent matches the host's architecture and is for Linux VMs, so it can only be tested on Linux.
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      cp $out/share/lima/lima-guestagent.*.gz ./
+      gzip -dc lima-guestagent.*.gz > lima-guestagent
+      chmod +x lima-guestagent
+      [[ "$(./lima-guestagent --version | cut -d ' ' -f 3)" == "${finalAttrs.version}" ]]
+    ''
+    + ''
+      runHook postInstallCheck
+    '';
 
   passthru.updateScript = nix-update-script { };
 
