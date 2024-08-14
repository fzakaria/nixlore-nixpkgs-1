From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkVersions: init
Date: Wed, 14 Aug 2024 04:46:31 +0000
Message-ID: <334541.patch.f9f0b0ba2128@nixpkgs.nixlore.dev>
In-Reply-To: <334541@nixpkgs.nixlore.dev>
References: <334541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334541/commits/f9f0b0ba2128ad95968e709416db79067f385a71
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of the "Multiversion Packages" RFC. Introduces the `mkVersions`
function which generates an attribute set of multiple versions of a
particular package.
---
 pkgs/build-support/mkversions/default.nix | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/build-support/mkversions/default.nix

diff --git a/pkgs/build-support/mkversions/default.nix b/pkgs/build-support/mkversions/default.nix
new file mode 100644
index 000000000000..f1c18e2097bc
--- /dev/null
+++ b/pkgs/build-support/mkversions/default.nix
@@ -0,0 +1,17 @@
+{ lib, callPackage }:
+{
+  package,
+  versions,
+  mkName ? lib.versions.majorMinor,
+  mkPackage ? callPackage package,
+}@args:
+lib.recurseIntoAttrs (
+  lib.mapAttrs' (
+    version: pkgArgs:
+    let
+      name = pkgArgs.name or mkName version;
+      pkg = mkPackage (builtins.removeAttrs [ "name" ] pkgArgs // { inherit version; });
+    in
+    lib.nameValuePair name pkg
+  ) versions
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16102d8ee87b..f1342479e60f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1276,6 +1276,8 @@ with pkgs;
   mkShell = callPackage ../build-support/mkshell { };
   mkShellNoCC = mkShell.override { stdenv = stdenvNoCC; };
 
+  mkVersions = callPackage ../build-support/mkversions { };
+
   mokutil = callPackage ../tools/security/mokutil { };
 
   mpsolve = libsForQt5.callPackage ../applications/science/math/mpsolve { };
