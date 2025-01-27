From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rocq: init at 9.0+rc1
Date: Mon, 27 Jan 2025 23:27:35 +0000
Message-ID: <377439.patch.1ca176427921@nixpkgs.nixlore.dev>
In-Reply-To: <377439@nixpkgs.nixlore.dev>
References: <377439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377439/commits/1ca17642792162ea942a7dd30d033a84941e5977
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |   6 +
 .../science/logic/rocq-core/default.nix       | 152 +++++++++++
 pkgs/build-support/rocq/default.nix           | 239 ++++++++++++++++++
 .../rocq-modules/stdlib/default.nix           |  47 ++++
 pkgs/top-level/all-packages.nix               |  11 +-
 pkgs/top-level/rocq-packages.nix              |  56 ++++
 6 files changed, 510 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/science/logic/rocq-core/default.nix
 create mode 100644 pkgs/build-support/rocq/default.nix
 create mode 100644 pkgs/development/rocq-modules/stdlib/default.nix
 create mode 100644 pkgs/top-level/rocq-packages.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f3d03f99db7f..606d014c4572 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18723,6 +18723,12 @@
     githubId = 4633847;
     name = "Ben Hamlin";
   };
+  proux01 = {
+    email = "pierre.roux@onera.fr";
+    github = "proux01";
+    githubId = 15833376;
+    name = "Pierre ROux";
+  };
   prrlvr = {
     email = "po@prrlvr.fr";
     github = "prrlvr";
diff --git a/pkgs/applications/science/logic/rocq-core/default.nix b/pkgs/applications/science/logic/rocq-core/default.nix
new file mode 100644
index 000000000000..88d8dcf26616
--- /dev/null
+++ b/pkgs/applications/science/logic/rocq-core/default.nix
@@ -0,0 +1,152 @@
+# - The csdp program used for the Micromega tactic is statically referenced.
+#   However, rocq can build without csdp by setting it to null.
+#   In this case some Micromega tactics will search the user's path for the csdp program and will fail if it is not found.
+# - The exact version can be specified through the `version` argument to
+#   the derivation; it defaults to the latest stable version.
+
+{ lib, stdenv, fetchzip, fetchurl, writeText, pkg-config
+, customOCamlPackages ? null
+, ocamlPackages_4_14
+, ncurses
+, csdp ? null
+, version, rocq-version ? null
+}@args:
+let
+  lib = import ../../../../build-support/coq/extra-lib.nix { inherit (args) lib; };
+
+  release = {
+   "9.0+rc1".sha256 = "sha256-TLq925HFdizxyHjKRMeHBH9rLRpLNUiVIfA1JSMgYXA=";
+  };
+  releaseRev = v: "V${v}";
+  fetched = import ../../../../build-support/coq/meta-fetch/default.nix
+    { inherit lib stdenv fetchzip fetchurl; }
+    { inherit release releaseRev; location = { owner = "coq"; repo = "coq";}; }
+    args.version;
+  version = fetched.version;
+  rocq-version = args.rocq-version or (if version != "dev" then lib.versions.majorMinor version else "dev");
+  csdpPatch = lib.optionalString (csdp != null) ''
+    substituteInPlace plugins/micromega/sos.ml --replace-warn "; csdp" "; ${csdp}/bin/csdp"
+    substituteInPlace plugins/micromega/coq_micromega.ml --replace-warn "System.is_in_system_path \"csdp\"" "true"
+  '';
+  ocamlPackages = if customOCamlPackages != null then customOCamlPackages
+    else ocamlPackages_4_14;
+  ocamlNativeBuildInputs = [ ocamlPackages.ocaml ocamlPackages.findlib ocamlPackages.dune_3 ];
+  ocamlPropagatedBuildInputs = [ ocamlPackages.zarith ];
+self = stdenv.mkDerivation {
+  pname = "rocq";
+  inherit (fetched) version src;
+
+  passthru = {
+    inherit rocq-version;
+    inherit ocamlPackages ocamlNativeBuildInputs;
+    inherit ocamlPropagatedBuildInputs;
+    emacsBufferSetup = pkgs: ''
+      ; Propagate rocq paths to children
+      (inherit-local-permanent coq-prog-name "${self}/bin/rocq repl")
+      (inherit-local-permanent coq-dependency-analyzer "${self}/bin/rocq dep")
+      (inherit-local-permanent coq-compiler "${self}/bin/rocq c")
+      ; If the coq-library path was already set, re-set it based on our current rocq
+      (when (fboundp 'get-coq-library-directory)
+        (inherit-local-permanent coq-library-directory (get-coq-library-directory))
+        (coq-prog-args))
+      (mapc (lambda (arg)
+        (when (file-directory-p (concat arg "/lib/coq/${rocq-version}/user-contrib"))
+          (setenv "ROCQPATH" (concat (getenv "ROCQPATH") ":" arg "/lib/coq/${rocq-version}/user-contrib")))) '(${lib.concatStringsSep " " (map (pkg: "\"${pkg}\"") pkgs)}))
+      ; TODO Abstract this pattern from here and nixBufferBuilders.withPackages!
+      (defvar nixpkgs--rocq-buffer-count 0)
+      (when (eq nixpkgs--rocq-buffer-count 0)
+        (make-variable-buffer-local 'nixpkgs--is-nixpkgs-rocq-buffer)
+        (defun nixpkgs--rocq-inherit (buf)
+          (inherit-local-inherit-child buf)
+          (with-current-buffer buf
+            (setq nixpkgs--rocq-buffer-count (1+ nixpkgs--rocq-buffer-count))
+            (add-hook 'kill-buffer-hook 'nixpkgs--decrement-rocq-buffer-count nil t))
+          buf)
+        ; When generating a scomint buffer, do inherit-local inheritance and make it a nixpkgs-rocq buffer
+        (defun nixpkgs--around-scomint-make (orig &rest r)
+          (if nixpkgs--is-nixpkgs-rocq-buffer
+              (progn
+                (advice-add 'get-buffer-create :filter-return #'nixpkgs--rocq-inherit)
+                (apply orig r)
+                (advice-remove 'get-buffer-create #'nixpkgs--rocq-inherit))
+            (apply orig r)))
+        (advice-add 'scomint-make :around #'nixpkgs--around-scomint-make)
+        ; When we have no more rocq buffers, tear down the buffer handling
+        (defun nixpkgs--decrement-rocq-buffer-count ()
+          (setq nixpkgs--rocq-buffer-count (1- nixpkgs--rocq-buffer-count))
+          (when (eq nixpkgs--rocq-buffer-count 0)
+            (advice-remove 'scomint-make #'nixpkgs--around-scomint-make)
+            (fmakunbound 'nixpkgs--around-scomint-make)
+            (fmakunbound 'nixpkgs--rocq-inherit)
+            (fmakunbound 'nixpkgs--decrement-rocq-buffer-count))))
+      (setq nixpkgs--rocq-buffer-count (1+ nixpkgs--rocq-buffer-count))
+      (add-hook 'kill-buffer-hook 'nixpkgs--decrement-rocq-buffer-count nil t)
+      (setq nixpkgs--is-nixpkgs-rocq-buffer t)
+      (inherit-local 'nixpkgs--is-nixpkgs-rocq-buffer)
+    '';
+  };
+
+  nativeBuildInputs = [ pkg-config ]
+    ++ ocamlNativeBuildInputs;
+  buildInputs = [ ncurses ];
+
+  propagatedBuildInputs = ocamlPropagatedBuildInputs;
+
+  postPatch = ''
+    UNAME=$(type -tp uname)
+    RM=$(type -tp rm)
+    substituteInPlace tools/beautify-archive --replace-warn "/bin/rm" "$RM"
+    ${csdpPatch}
+  '';
+
+  setupHook = writeText "setupHook.sh" ''
+    addRocqPath () {
+      if test -d "''$1/lib/coq/${rocq-version}/user-contrib"; then
+        export ROCQPATH="''${ROCQPATH-}''${ROCQPATH:+:}''$1/lib/coq/${rocq-version}/user-contrib/"
+      fi
+    }
+
+    addEnvHooks "$targetOffset" addRocqPath
+  '';
+
+  preConfigure = ''
+    patchShebangs dev/tools/
+  '';
+
+  prefixKey = "-prefix ";
+
+  enableParallelBuilding = true;
+
+  createFindlibDestdir = true;
+
+  buildPhase = ''
+    runHook preBuild
+    make dunestrap
+    dune build -p rocq-runtime,rocq-core -j $NIX_BUILD_CORES
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    dune install --prefix $out rocq-runtime rocq-core
+    ln -s $out/lib/rocq-runtime $OCAMLFIND_DESTDIR/rocq-runtime
+    ln -s $out/lib/rocq-core $OCAMLFIND_DESTDIR/rocq-core
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "The Rocq Prover";
+    longDescription = ''
+      The Rocq Prover is an interactive theorem prover, or proof assistant. It provides
+      a formal language to write mathematical definitions, executable
+      algorithms and theorems together with an environment for
+      semi-interactive development of machine-checked proofs.
+    '';
+    homepage = "https://rocq-prover.org";
+    license = licenses.lgpl21;
+    branch = rocq-version;
+    maintainers = with maintainers; [ proux01 roconnor vbgl Zimmi48 ];
+    platforms = platforms.unix;
+    mainProgram = "rocq";
+  };
+}; in self
diff --git a/pkgs/build-support/rocq/default.nix b/pkgs/build-support/rocq/default.nix
new file mode 100644
index 000000000000..367b4b8666b8
--- /dev/null
+++ b/pkgs/build-support/rocq/default.nix
@@ -0,0 +1,239 @@
+{
+  lib,
+  stdenv,
+  rocqPackages,
+  rocq-core,
+  which,
+  fetchzip,
+  fetchurl,
+}@args:
+
+let
+  lib = import ../coq/extra-lib.nix {
+    inherit (args) lib;
+  };
+
+  inherit (lib)
+    concatStringsSep
+    flip
+    foldl
+    isFunction
+    isString
+    optional
+    optionalAttrs
+    optionals
+    optionalString
+    pred
+    remove
+    switch
+    versions
+    ;
+
+  inherit (lib.attrsets) removeAttrs;
+  inherit (lib.strings) match;
+
+  isGitHubDomain = d: match "^github.*" d != null;
+  isGitLabDomain = d: match "^gitlab.*" d != null;
+in
+
+{
+  pname,
+  version ? null,
+  fetcher ? null,
+  owner ? "coq-community",
+  domain ? "github.com",
+  repo ? pname,
+  defaultVersion ? null,
+  releaseRev ? (v: v),
+  displayVersion ? { },
+  release ? { },
+  buildInputs ? [ ],
+  nativeBuildInputs ? [ ],
+  extraBuildInputs ? [ ],
+  extraNativeBuildInputs ? [ ],
+  overrideBuildInputs ? [ ],
+  overrideNativeBuildInputs ? [ ],
+  namePrefix ? [ "rocq-core" ],
+  enableParallelBuilding ? true,
+  extraInstallFlags ? [ ],
+  setROCQBIN ? true,
+  mlPlugin ? false,
+  useMelquiondRemake ? null,
+  dropAttrs ? [ ],
+  keepAttrs ? [ ],
+  dropDerivationAttrs ? [ ],
+  useDuneifVersion ? (x: false),
+  useDune ? false,
+  opam-name ? (concatStringsSep "-" (namePrefix ++ [ pname ])),
+  ...
+}@args:
+let
+  args-to-remove = foldl (flip remove) (
+    [
+      "version"
+      "fetcher"
+      "repo"
+      "owner"
+      "domain"
+      "releaseRev"
+      "displayVersion"
+      "defaultVersion"
+      "useMelquiondRemake"
+      "release"
+      "buildInputs"
+      "nativeBuildInputs"
+      "extraBuildInputs"
+      "extraNativeBuildInputs"
+      "overrideBuildInputs"
+      "overrideNativeBuildInputs"
+      "namePrefix"
+      "meta"
+      "useDuneifVersion"
+      "useDune"
+      "opam-name"
+      "extraInstallFlags"
+      "setROCQBIN"
+      "mlPlugin"
+      "dropAttrs"
+      "dropDerivationAttrs"
+      "keepAttrs"
+    ]
+    ++ dropAttrs
+  ) keepAttrs;
+  fetch =
+    import ../coq/meta-fetch/default.nix
+      {
+        inherit
+          lib
+          stdenv
+          fetchzip
+          fetchurl
+          ;
+      }
+      (
+        {
+          inherit release releaseRev;
+          location = { inherit domain owner repo; };
+        }
+        // optionalAttrs (args ? fetcher) { inherit fetcher; }
+      );
+  fetched = fetch (if version != null then version else defaultVersion);
+  display-pkg =
+    n: sep: v:
+    let
+      d = displayVersion.${n} or (if sep == "" then ".." else true);
+    in
+    n
+    + optionalString (v != "" && v != null) (
+      switch d [
+        {
+          case = true;
+          out = sep + v;
+        }
+        {
+          case = ".";
+          out = sep + versions.major v;
+        }
+        {
+          case = "..";
+          out = sep + versions.majorMinor v;
+        }
+        {
+          case = "...";
+          out = sep + versions.majorMinorPatch v;
+        }
+        {
+          case = isFunction;
+          out = optionalString (d v != "") (sep + d v);
+        }
+        {
+          case = isString;
+          out = optionalString (d != "") (sep + d);
+        }
+      ] ""
+    )
+    + optionalString (v == null) "-broken";
+  append-version = p: n: p + display-pkg n "" rocqPackages.${n}.version + "-";
+  prefix-name = foldl append-version "" namePrefix;
+  useDune = args.useDune or (useDuneifVersion fetched.version);
+  rocqlib-flags =
+      [
+        "COQLIBINSTALL=$(out)/lib/coq/${rocq-core.rocq-version}/user-contrib"
+        "COQPLUGININSTALL=$(OCAMLFIND_DESTDIR)"
+      ];
+  docdir-flags =
+      [ "COQDOCINSTALL=$(out)/share/coq/${rocq-core.rocq-version}/user-contrib" ];
+in
+
+stdenv.mkDerivation (
+  removeAttrs (
+    {
+
+      name = prefix-name + (display-pkg pname "-" fetched.version);
+
+      inherit (fetched) version src;
+
+      nativeBuildInputs =
+        args.overrideNativeBuildInputs or (
+          [ which ]
+          ++ optional useDune rocq-core.ocamlPackages.dune_3
+          ++ optionals (useDune || mlPlugin) [
+            rocq-core.ocamlPackages.ocaml
+            rocq-core.ocamlPackages.findlib
+          ]
+          ++ (args.nativeBuildInputs or [ ])
+          ++ extraNativeBuildInputs
+        );
+      buildInputs =
+        args.overrideBuildInputs or ([ rocq-core ] ++ (args.buildInputs or [ ]) ++ extraBuildInputs);
+      inherit enableParallelBuilding;
+
+      meta =
+        (
+          {
+            platforms = rocq-core.meta.platforms;
+          }
+          // (switch domain [
+            {
+              case = pred.union isGitHubDomain isGitLabDomain;
+              out = {
+                homepage = "https://${domain}/${owner}/${repo}";
+              };
+            }
+          ] { })
+          // optionalAttrs (fetched.broken or false) {
+            rocqFilter = true;
+            broken = true;
+          }
+        )
+        // (args.meta or { });
+
+    }
+    // (optionalAttrs setROCQBIN { ROCQBIN = "${rocq-core}/bin/"; })
+    // (optionalAttrs (!args ? installPhase && !args ? useMelquiondRemake) {
+      installFlags = rocqlib-flags ++ docdir-flags ++ extraInstallFlags;
+    })
+    // (optionalAttrs useDune {
+      buildPhase = ''
+        runHook preBuild
+        dune build -p ${opam-name} ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
+        runHook postBuild
+      '';
+      installPhase = ''
+        runHook preInstall
+        dune install --prefix=$out --libdir $OCAMLFIND_DESTDIR ${opam-name}
+        mkdir $out/lib/coq/
+        mv $OCAMLFIND_DESTDIR/coq $out/lib/coq/${rocq-core.rocq-version}
+        runHook postInstall
+      '';
+    })
+    // (optionalAttrs (args ? useMelquiondRemake) rec {
+      COQUSERCONTRIB = "$out/lib/coq/${rocq-core.rocq-version}/user-contrib";
+      preConfigurePhases = [ "autoconf" ];
+      configureFlags = [ "--libdir=${COQUSERCONTRIB}/${useMelquiondRemake.logpath or ""}" ];
+      buildPhase = "./remake -j$NIX_BUILD_CORES";
+      installPhase = "./remake install";
+    })
+    // (removeAttrs args args-to-remove)
+  ) dropDerivationAttrs
+)
diff --git a/pkgs/development/rocq-modules/stdlib/default.nix b/pkgs/development/rocq-modules/stdlib/default.nix
new file mode 100644
index 000000000000..6bfce6dacf24
--- /dev/null
+++ b/pkgs/development/rocq-modules/stdlib/default.nix
@@ -0,0 +1,47 @@
+{
+  rocq-core,
+  mkRocqDerivation,
+  lib,
+  version ? null,
+}:
+mkRocqDerivation {
+
+  pname = "stdlib";
+  repo = "stdlib";
+  owner = "coq";
+  opam-name = "rocq-stdlib";
+
+  inherit version;
+  defaultVersion =
+    with lib.versions;
+    lib.switch rocq-core.version [
+      { case = isEq "9.0"; out = "9.0+rc1"; }
+      { case = isLt "8.21"; out = "8.20"; }
+    ] null;
+  releaseRev = v: "V${v}";
+
+  release."9.0+rc1".sha256 = "sha256-raHwniQdpAX1HGlMofM8zVeXcmlUs+VJZZg5VF43k/M=";
+  release."8.20".sha256 = "sha256-AcoS4edUYCfJME1wx8UbuSQRF3jmxhArcZyPIoXcfu0=";
+
+  useDune = true;
+
+  configurePhase = ''
+    patchShebangs dev/with-rocq-wrap.sh
+  '';
+
+  buildPhase = ''
+    dev/with-rocq-wrap.sh dune build -p rocq-stdlib @install ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
+  '';
+
+  installPhase = ''
+    dev/with-rocq-wrap.sh dune install --root . rocq-stdlib --prefix=$out --libdir $OCAMLFIND_DESTDIR
+    mkdir $out/lib/coq/
+    mv $OCAMLFIND_DESTDIR/coq $out/lib/coq/${rocq-core.rocq-version}
+  '';
+
+  meta = {
+    description = "The Rocq Proof Assistant -- Standard Library";
+    license = lib.licenses.lgpl21Only;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30f86fc3ec11..460681298a84 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17107,10 +17107,19 @@ with pkgs;
     coqPackages_8_18 coq_8_18
     coqPackages_8_19 coq_8_19
     coqPackages_8_20 coq_8_20
-    coqPackages_9_0 coq_9_0
+    coqPackages_9_0  coq_9_0
     coqPackages      coq
   ;
 
+  inherit (callPackage ./rocq-packages.nix {
+    inherit (ocaml-ng)
+      ocamlPackages_4_14
+    ;
+  }) mkRocqPackages
+    rocqPackages_9_0 rocq-core_9_0
+    rocqPackages     rocq-core
+  ;
+
   coq-kernel = callPackage ../applications/editors/jupyter-kernels/coq { };
 
   cubicle = callPackage ../applications/science/logic/cubicle {
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
new file mode 100644
index 000000000000..c0d533c30d09
--- /dev/null
+++ b/pkgs/top-level/rocq-packages.nix
@@ -0,0 +1,56 @@
+{ lib, stdenv, fetchurl, fetchzip
+, callPackage, newScope, recurseIntoAttrs, ocamlPackages_4_14
+, fetchpatch, makeWrapper,
+}@args:
+let lib = import ../build-support/coq/extra-lib.nix {inherit (args) lib;}; in
+let
+  mkRocqPackages' = self: rocq-core:
+    let callPackage = self.callPackage; in {
+      inherit rocq-core lib;
+      rocqPackages = self // { __attrsFailEvaluation = true; recurseForDerivations = false; };
+
+      metaFetch = import ../build-support/coq/meta-fetch/default.nix
+        {inherit lib stdenv fetchzip fetchurl; };
+      mkRocqDerivation = lib.makeOverridable (callPackage ../build-support/rocq {});
+
+      stdlib = callPackage ../development/rocq-modules/stdlib {};
+
+      filterPackages = doesFilter: if doesFilter then filterRocqPackages self else self;
+    };
+
+  filterRocqPackages = set:
+    lib.listToAttrs (
+      lib.concatMap (name: let v = set.${name} or null; in
+          lib.optional (! v.meta.rocqFilter or false)
+            (lib.nameValuePair name (
+              if lib.isAttrs v && v.recurseForDerivations or false
+              then filterRocqPackages v
+              else v))
+      ) (lib.attrNames set)
+    );
+  mkRocq = version: callPackage ../applications/science/logic/rocq-core {
+    inherit version
+      ocamlPackages_4_14
+    ;
+  };
+in rec {
+
+  /* The function `mkRocqPackages` takes as input a derivation for Rocq and produces
+   * a set of libraries built with that specific Rocq. More libraries are known to
+   * this function than what is compatible with that version of Rocq. Therefore,
+   * libraries that are not known to be compatible are removed (filtered out) from
+   * the resulting set. For meta-programming purposes (inpecting the derivations
+   * rather than building the libraries) this filtering can be disabled by setting
+   * a `dontFilter` attribute into the Rocq derivation.
+   */
+  mkRocqPackages = rocq-core:
+    let self = lib.makeScope newScope (lib.flip mkRocqPackages' rocq-core); in
+    self.filterPackages (! rocq-core.dontFilter or false);
+
+  rocq-core_9_0  = mkRocq "9.0+rc1";
+
+  rocqPackages_9_0 = mkRocqPackages rocq-core_9_0;
+
+  rocqPackages = recurseIntoAttrs rocqPackages_9_0;
+  rocq-core = rocqPackages.rocq-core;
+}
