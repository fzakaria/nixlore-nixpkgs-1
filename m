From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fetchurl: add `unpacked` passthru
Date: Tue, 25 Mar 2025 01:45:56 +0000
Message-ID: <392938.patch.c903654ffade@nixpkgs.nixlore.dev>
In-Reply-To: <392938@nixpkgs.nixlore.dev>
References: <392938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392938/commits/c903654ffade9b91989286962f6c6dad9059fa9e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/fetchers.chapter.md   | 12 +++++-
 pkgs/build-support/fetchurl/default.nix | 56 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  1 +
 3 files changed, 68 insertions(+), 1 deletion(-)

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index fd7b41f64c70..18cee0a22228 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -399,6 +399,17 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
 : The same `url` attribute passed in the argument to `fetchurl`.
 
+`unpacked` (Derivation)
+
+: A convenience derivation for quick access to downloaded archives, as unpacked by the standard [`unpackPhase`](#ssec-unpack-phase) in [`stdenv`](#chap-stdenv).
+  If `recursiveHash` is set to `true` then this output will avoid unnecessary builds and reference the `fetchurl` result directly.
+
+  This attribute can be quickly built with e.g. `nix-build . -A hello.src.unpacked`.
+  Internally it makes use of `pkgs.srcOnly`, but it will not apply any patches since it is not aware of any.
+
+  Using this will push duplicate data to the store.
+  As such it will raise a warning on instantiation, primarily to disallow use within Nixpkgs.
+
 ### Examples {#ssec-pkgs-fetchers-fetchurl-examples}
 
 :::{.example #ex-fetchers-fetchurl-nixpkgs-version}
@@ -928,4 +939,3 @@ fetchtorrent {
 
 - `config`: When using `transmission` as the `backend`, a json configuration can
   be supplied to transmission. Refer to the [upstream documentation](https://github.com/transmission/transmission/blob/main/docs/Editing-Configuration-Files.md) for information on how to configure.
-
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 9575d98960fe..75584731d2ea 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -5,6 +5,7 @@
   },
   stdenvNoCC,
   curl, # Note that `curl' may be `null', in case of the native stdenvNoCC.
+  srcOnly ? null,
   cacert ? null,
 }:
 
@@ -199,6 +200,9 @@ assert
       curlOptsList = [ ${lib.concatMapStringsSep " " lib.strings.escapeNixString curlOpts} ];'' true;
 
 stdenvNoCC.mkDerivation (
+  # This is only for access to '_finalAttrs.finalPackage', please
+  # avoid referencing '_finalAttrs' for treewide eval performance reasons
+  _finalAttrs:
   (
     if (pname != "" && version != "") then
       { inherit pname version; }
@@ -273,6 +277,58 @@ stdenvNoCC.mkDerivation (
     inherit meta;
     passthru = {
       inherit url;
+      /**
+        A convenience derivation for quick access to downloaded
+        archives, as unpacked by the standard `unpackPhase` in `stdenv`.
+        If `recursiveHash` is set to `true` then this output will avoid
+        unnecessary builds and reference the `fetchurl` result directly.
+
+        This attribute can be quickly built with e.g. `nix-build . -A hello.src.unpacked`.
+        Internally it makes use of `pkgs.srcOnly`, but it will not apply any patches
+        since it is not aware of any.
+
+        Using this will push duplicate data to the store.
+        As such it will raise a warning on instantiation, primarily to disallow use within Nixpkgs.
+
+        # Examples
+
+        ```shell
+        $ nix-build . -A hello.src.unpacked
+        trace: evaluation warning: Avoid using `(fetchurl {...}).unpacked` in derivations as it will push duplicate data to the store and any cache.
+        this derivation will be built:
+          /nix/store/00b1nzgl2pdnxxardrbxv3349xvhcvz3-hello-2.12.1.tar.gz-unpacked-source.drv
+          building '/nix/store/00b1nzgl2pdnxxardrbxv3349xvhcvz3-hello-2.12.1.tar.gz-unpacked-source.drv'
+        Running phase: unpackPhase
+        unpacking source archive /nix/store/pa10z4ngm0g83kx9mssrqzz30s84vq7k-hello-2.12.1.tar.gz
+        source root is hello-2.12.1
+        setting SOURCE_DATE_EPOCH to timestamp 1653865426 of file "hello-2.12.1/ChangeLog"
+        $ head -n2 result/README
+        This is the README file for the GNU Hello distribution.
+        Hello prints a friendly greeting.  It also serves as a sample GNU
+        ```
+      */
+      unpacked =
+        lib.warnOnInstantiate
+          "Avoid using `(fetchurl {...}).unpacked` in derivations as it will push duplicate data to the store and any cache."
+          (
+            if srcOnly == null then
+              null # early on bootstrap, not needed
+            else if recursiveHash then
+              lib.removeAttrs _finalAttrs.finalPackage [ "unpacked" ]
+              // {
+                passthru = removeAttrs _finalAttrs.finalPackage.passthru [ "unpacked" ];
+              }
+            else
+              srcOnly {
+                name = "${_finalAttrs.finalPackage.name}-unpacked";
+                src = _finalAttrs.finalPackage;
+                stdenv = stdenvNoCC;
+                inherit preferLocalBuild;
+                passthru = {
+                  inherit url;
+                } // passthru;
+              }
+          );
     } // passthru;
   }
 )
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2abb8a327f4..b5523cb12796 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -643,6 +643,7 @@ with pkgs;
       makeOverridable (import ../build-support/fetchurl) {
         inherit lib stdenvNoCC buildPackages;
         inherit cacert;
+        inherit srcOnly;
         curl = buildPackages.curlMinimal.override (old: rec {
           # break dependency cycles
           fetchurl = stdenv.fetchurlBoot;
