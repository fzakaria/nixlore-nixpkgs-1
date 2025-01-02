From: "Jack Wilsdon" <jack@wilsdon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-firewall-tool: fix cross compilation
Date: Thu, 02 Jan 2025 03:10:49 +0000
Message-ID: <370109.patch.2e846b4c9ecd@nixpkgs.nixlore.dev>
In-Reply-To: <370109@nixpkgs.nixlore.dev>
References: <370109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370109/commits/2e846b4c9ecd4dc8cf685ce79cd694ecad4b122a
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-firewall-tool/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-firewall-tool/package.nix b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
index a896109aa6a4..57a85440e3dd 100644
--- a/pkgs/by-name/ni/nixos-firewall-tool/package.nix
+++ b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
@@ -3,7 +3,7 @@
   lib,
   bash,
   installShellFiles,
-  shellcheck-minimal,
+  pkgsBuildHost,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -27,10 +27,10 @@ stdenvNoCC.mkDerivation {
 
   # Skip shellcheck if GHC is not available, see writeShellApplication.
   doCheck =
-    lib.meta.availableOn stdenvNoCC.buildPlatform shellcheck-minimal.compiler
-    && (builtins.tryEval shellcheck-minimal.compiler.outPath).success;
+    lib.meta.availableOn stdenvNoCC.buildPlatform pkgsBuildHost.shellcheck-minimal.compiler
+    && (builtins.tryEval pkgsBuildHost.shellcheck-minimal.compiler.outPath).success;
   checkPhase = ''
-    ${lib.getExe shellcheck-minimal} nixos-firewall-tool
+    ${lib.getExe pkgsBuildHost.shellcheck-minimal} nixos-firewall-tool
   '';
 
   meta = with lib; {
