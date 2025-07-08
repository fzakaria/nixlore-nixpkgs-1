From: "Katalin Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] releaseTools: remove debBuild
Date: Tue, 08 Jul 2025 01:26:25 +0000
Message-ID: <423355.patch.1b4d1dd6180b@nixpkgs.nixlore.dev>
In-Reply-To: <423355@nixpkgs.nixlore.dev>
References: <423355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423355/commits/1b4d1dd6180b361edeef1b35ddf887bd42177ab6
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken, unused, undocumented and unmaintained. Fails with 'mkdir:
command not found' when building any image because the postHook
runs before the VM is started in addition to inside the VM.
---
 doc/release-notes/rl-2511.section.md        |   2 +
 pkgs/build-support/release/debian-build.nix | 110 --------------------
 pkgs/build-support/release/default.nix      |  15 +--
 3 files changed, 3 insertions(+), 124 deletions(-)
 delete mode 100644 pkgs/build-support/release/debian-build.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 5192f7a7d48b..2c4f80b6916e 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -166,6 +166,8 @@
 
 - `deabbeef` no longer support `gtk2`.
 
+- `releaseTools.debBuild` has been removed.
+
 - `tooling-language-server` has been renamed to `deputy` (both the package and binary), following the rename of the upstream project.
 
 - `fetchFromBitBucket` has gained a `fetchgit` backend when passing in git-related arguments similar to `fetchFromGitHub`.
diff --git a/pkgs/build-support/release/debian-build.nix b/pkgs/build-support/release/debian-build.nix
deleted file mode 100644
index 2359587665b8..000000000000
--- a/pkgs/build-support/release/debian-build.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-# This function compiles a source tarball in a virtual machine image
-# that contains a Debian-like (i.e. dpkg-based) OS.
-
-{
-  name ? "debian-build",
-  diskImage,
-  src,
-  lib,
-  stdenv,
-  vmTools,
-  checkinstall,
-  fsTranslation ? false,
-  # Features provided by this package.
-  debProvides ? [ ],
-  # Features required by this package.
-  debRequires ? [ ],
-  ...
-}@args:
-
-vmTools.runInLinuxImage (
-  stdenv.mkDerivation (
-
-    {
-      doCheck = true;
-
-      prefix = "/usr";
-
-      prePhases = [
-        "installExtraDebsPhase"
-        "sysInfoPhase"
-      ];
-    }
-
-    // removeAttrs args [
-      "vmTools"
-      "lib"
-    ]
-    //
-
-      {
-        name = name + "-" + diskImage.name + (lib.optionalString (src ? version) "-${src.version}");
-
-        # !!! cut&paste from rpm-build.nix
-        postHook = ''
-          . ${./functions.sh}
-          propagateImageName
-          src=$(findTarball $src)
-        '';
-
-        installExtraDebsPhase = ''
-          for i in $extraDebs; do
-            dpkg --install $(ls $i/debs/*.deb | sort | head -1)
-          done
-        '';
-
-        sysInfoPhase = ''
-          [ ! -f /etc/lsb-release ] || (source /etc/lsb-release; echo "OS release: $DISTRIB_DESCRIPTION")
-          echo "System/kernel: $(uname -a)"
-          if test -e /etc/debian_version; then echo "Debian release: $(cat /etc/debian_version)"; fi
-          echo "installed Debian packages"
-          dpkg-query --list
-        '';
-
-        installPhase = ''
-          eval "$preInstall"
-          export LOGNAME=root
-
-          # otherwise build hangs when it wants to display
-          # the log file
-          export PAGER=cat
-          ${checkinstall}/sbin/checkinstall --nodoc -y -D \
-            --fstrans=${lib.boolToYesNo fsTranslation} \
-            --requires="${lib.concatStringsSep "," debRequires}" \
-            --provides="${lib.concatStringsSep "," debProvides}" \
-            ${
-              if (src ? version) then "--pkgversion=$(echo ${src.version} | tr _ -)" else "--pkgversion=0.0.0"
-            } \
-            ''${debMaintainer:+--maintainer="'$debMaintainer'"} \
-            ''${debName:+--pkgname="'$debName'"} \
-            $checkInstallFlags \
-            -- \
-            $SHELL -c "''${installCommand:-make install}"
-
-          mkdir -p $out/debs
-          find . -name "*.deb" -exec cp {} $out/debs \;
-
-          [ "$(echo $out/debs/*.deb)" != "" ]
-
-          for i in $out/debs/*.deb; do
-            echo "Generated DEB package: $i"
-            dpkg-deb --info "$i"
-            pkgName=$(dpkg-deb -W "$i" | awk '{print $1}')
-            echo "file deb $i" >> $out/nix-support/hydra-build-products
-          done
-          dpkg -i $out/debs/*.deb
-
-          for i in $extraDebs; do
-            echo "file deb-extra $(ls $i/debs/*.deb | sort | head -1)" >> $out/nix-support/hydra-build-products
-          done
-
-          eval "$postInstall"
-        '';
-
-        meta = (lib.optionalAttrs (args ? meta) args.meta) // {
-          description = "Deb package for ${diskImage.fullName}";
-        };
-      }
-
-  )
-)
diff --git a/pkgs/build-support/release/default.nix b/pkgs/build-support/release/default.nix
index 6ad860d4fac9..e4582f83b2fb 100644
--- a/pkgs/build-support/release/default.nix
+++ b/pkgs/build-support/release/default.nix
@@ -21,6 +21,7 @@ let
 in
 
 rec {
+  debBuild = throw "removed (8 Jul 2025)";
 
   sourceTarball =
     args:
@@ -105,20 +106,6 @@ rec {
       // args
     );
 
-  debBuild =
-    args:
-    import ./debian-build.nix (
-      {
-        inherit
-          lib
-          stdenv
-          vmTools
-          checkinstall
-          ;
-      }
-      // args
-    );
-
   aggregate =
     {
       name,
