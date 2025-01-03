From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-firewall-tool: fix cross-compilation
Date: Fri, 03 Jan 2025 20:37:49 +0000
Message-ID: <370712.patch.c26cfcbf950d@nixpkgs.nixlore.dev>
In-Reply-To: <370712@nixpkgs.nixlore.dev>
References: <370712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370712/commits/c26cfcbf950d2e9c31a2707ea6fa32b397c6149a
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shellcheck dependency should be placed in `nativeCheckInputs` to
ensure it is obtained from the correct package-set.
---
 pkgs/by-name/ni/nixos-firewall-tool/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-firewall-tool/package.nix b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
index a896109aa6a4..9c1aa059d32d 100644
--- a/pkgs/by-name/ni/nixos-firewall-tool/package.nix
+++ b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
@@ -6,7 +6,7 @@
   shellcheck-minimal,
 }:
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   name = "nixos-firewall-tool";
 
   src = builtins.filterSource (name: _: !(lib.hasSuffix ".nix" name)) ./.;
@@ -14,6 +14,7 @@ stdenvNoCC.mkDerivation {
   strictDeps = true;
   buildInputs = [ bash ];
   nativeBuildInputs = [ installShellFiles ];
+  nativeCheckInputs = lib.optionals finalAttrs.doCheck [ shellcheck-minimal ];
 
   postPatch = ''
     patchShebangs --host nixos-firewall-tool
@@ -30,7 +31,7 @@ stdenvNoCC.mkDerivation {
     lib.meta.availableOn stdenvNoCC.buildPlatform shellcheck-minimal.compiler
     && (builtins.tryEval shellcheck-minimal.compiler.outPath).success;
   checkPhase = ''
-    ${lib.getExe shellcheck-minimal} nixos-firewall-tool
+    shellcheck nixos-firewall-tool
   '';
 
   meta = with lib; {
@@ -44,4 +45,4 @@ stdenvNoCC.mkDerivation {
     platforms = platforms.linux;
     mainProgram = "nixos-firewall-tool";
   };
-}
+})
