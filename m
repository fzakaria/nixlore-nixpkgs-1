From: "Katalin Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] releaseTools: remove rpmBuild
Date: Tue, 08 Jul 2025 01:26:26 +0000
Message-ID: <423355.patch.30e3ead203f6@nixpkgs.nixlore.dev>
In-Reply-To: <423355@nixpkgs.nixlore.dev>
References: <423355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423355/commits/30e3ead203f61a37ca386ee3e86cb1af6c91f40c
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Undocumented, unmaintained and unused.
---
 doc/release-notes/rl-2511.section.md     |  2 +-
 pkgs/build-support/release/default.nix   | 10 +---
 pkgs/build-support/release/rpm-build.nix | 59 ------------------------
 3 files changed, 2 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/build-support/release/rpm-build.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 2c4f80b6916e..56f918212773 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -166,7 +166,7 @@
 
 - `deabbeef` no longer support `gtk2`.
 
-- `releaseTools.debBuild` has been removed.
+- `debBuild` and `rpmBuild` in `releaseTools` have been removed.
 
 - `tooling-language-server` has been renamed to `deputy` (both the package and binary), following the rename of the upstream project.
 
diff --git a/pkgs/build-support/release/default.nix b/pkgs/build-support/release/default.nix
index e4582f83b2fb..78f1b811b366 100644
--- a/pkgs/build-support/release/default.nix
+++ b/pkgs/build-support/release/default.nix
@@ -22,6 +22,7 @@ in
 
 rec {
   debBuild = throw "removed (8 Jul 2025)";
+  rpmBuild = throw "removed (8 Jul 2025)";
 
   sourceTarball =
     args:
@@ -97,15 +98,6 @@ rec {
       // args
     );
 
-  rpmBuild =
-    args:
-    import ./rpm-build.nix (
-      {
-        inherit lib vmTools;
-      }
-      // args
-    );
-
   aggregate =
     {
       name,
diff --git a/pkgs/build-support/release/rpm-build.nix b/pkgs/build-support/release/rpm-build.nix
deleted file mode 100644
index ee50f0a1e63b..000000000000
--- a/pkgs/build-support/release/rpm-build.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-# This function builds an RPM from a source tarball that contains a
-# RPM spec file (i.e., one that can be built using `rpmbuild -ta').
-
-{
-  name ? "rpm-build",
-  diskImage,
-  src,
-  lib,
-  vmTools,
-  ...
-}@args:
-
-vmTools.buildRPM (
-
-  removeAttrs args [ "vmTools" ]
-  //
-
-    {
-      name = name + "-" + diskImage.name + (lib.optionalString (src ? version) "-${src.version}");
-
-      preBuild = ''
-        . ${./functions.sh}
-        propagateImageName
-        src=$(findTarball $src)
-      '';
-
-      postInstall = ''
-        declare -a rpms rpmNames
-        for i in $out/rpms/*/*.rpm; do
-          if echo $i | grep -vq "\.src\.rpm$"; then
-            echo "file rpm $i" >> $out/nix-support/hydra-build-products
-            rpms+=($i)
-            rpmNames+=("$(rpm -qp "$i")")
-          fi
-        done
-
-        echo "installing ''${rpms[*]}..."
-        rpm -Up ''${rpms[*]} --excludepath /nix/store
-
-        eval "$postRPMInstall"
-
-        echo "uninstalling ''${rpmNames[*]}..."
-        rpm -e ''${rpmNames[*]} --nodeps
-
-        for i in $out/rpms/*/*.src.rpm; do
-          echo "file srpm $i" >> $out/nix-support/hydra-build-products
-        done
-
-        for rpmdir in $extraRPMs ; do
-          echo "file rpm-extra $(ls $rpmdir/rpms/*/*.rpm | grep -v 'src\.rpm' | sort | head -1)" >> $out/nix-support/hydra-build-products
-        done
-      '';
-
-      meta = (lib.optionalAttrs (args ? meta) args.meta) // {
-        description = "RPM package for ${diskImage.fullName}";
-      };
-    }
-
-)
