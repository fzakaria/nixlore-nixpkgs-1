From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] nixos-rebuild-ng: set TMPDIR in darwin
Date: Tue, 10 Dec 2024 13:32:14 +0000
Message-ID: <363922.patch.1d3c452d635c@nixpkgs.nixlore.dev>
In-Reply-To: <363922@nixpkgs.nixlore.dev>
References: <363922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363922/commits/1d3c452d635cf923dda03f9d254cf3a58c62c32b
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index c09bd8ce861f..1ad39b0e686b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   callPackage,
   installShellFiles,
   mkShell,
@@ -12,6 +13,9 @@
   withNgSuffix ? true,
   withReexec ? false,
   withShellFiles ? true,
+  # Very long tmp dirs lead to "too long for Unix domain socket"
+  # SSH ControlPath errors. Especially macOS sets long TMPDIR paths.
+  withTmpdir ? if stdenv.hostPlatform.isDarwin then "/tmp" else null,
 }:
 let
   executable = if withNgSuffix then "nixos-rebuild-ng" else "nixos-rebuild";
@@ -73,6 +77,10 @@ python3Packages.buildPythonApplication rec {
 
   pytestFlagsArray = [ "-vv" ];
 
+  makeWrapperArgs = lib.optionals (withTmpdir != null) [
+    "--set TMPDIR ${withTmpdir}"
+  ];
+
   passthru =
     let
       python-with-pkgs = python3.withPackages (
