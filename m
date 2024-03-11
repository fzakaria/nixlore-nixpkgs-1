From: "Blaz Prah" <blaz@echo.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] upsnap: init at 4.2.7
Date: Mon, 11 Mar 2024 17:46:26 +0000
Message-ID: <295071.patch.34b3e95e1ba8@nixpkgs.nixlore.dev>
In-Reply-To: <295071@nixpkgs.nixlore.dev>
References: <295071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295071/commits/34b3e95e1ba86adc69c4070183032d4b2a808426
X-GitHub-Login: Doosty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../up/upsnap/mk-pnpm-package/derivation.nix  | 167 ++++++++++++++++++
 .../up/upsnap/mk-pnpm-package/lockfile.nix    | 126 +++++++++++++
 pkgs/by-name/up/upsnap/package.nix            |  47 +++++
 3 files changed, 340 insertions(+)
 create mode 100644 pkgs/by-name/up/upsnap/mk-pnpm-package/derivation.nix
 create mode 100644 pkgs/by-name/up/upsnap/mk-pnpm-package/lockfile.nix
 create mode 100644 pkgs/by-name/up/upsnap/package.nix

diff --git a/pkgs/by-name/up/upsnap/mk-pnpm-package/derivation.nix b/pkgs/by-name/up/upsnap/mk-pnpm-package/derivation.nix
new file mode 100644
index 000000000000..eb5fa192a973
--- /dev/null
+++ b/pkgs/by-name/up/upsnap/mk-pnpm-package/derivation.nix
@@ -0,0 +1,167 @@
+# source is <https://github.com/nzbr/pnpm2nix-nzbr/blob/main/derivation.nix>
+
+{ lib
+, stdenv
+, nodejs
+, pkg-config
+, callPackage
+, writeText
+, runCommand
+, ...
+}:
+
+with builtins; with lib; with callPackage ./lockfile.nix { };
+let
+  nodePkg = nodejs;
+  pkgConfigPkg = pkg-config;
+in
+{
+  mkPnpmPackage =
+    { src
+    , packageJSON ? src + "/package.json"
+    , pnpmLockYaml ? src + "/pnpm-lock.yaml"
+    , pname ? (fromJSON (readFile packageJSON)).name
+    , version ? (fromJSON (readFile packageJSON)).version or null
+    , name ? if version != null then "${pname}-${version}" else pname
+    , registry ? "https://registry.npmjs.org"
+    , script ? "build"
+    , distDir ? "dist"
+    , installInPlace ? false
+    , installEnv ? { }
+    , noDevDependencies ? false
+    , extraNodeModuleSources ? [ ]
+    , copyPnpmStore ? true
+    , copyNodeModules ? false
+    , extraBuildInputs ? [ ]
+    , nodejs ? nodePkg
+    , pnpm ? nodejs.pkgs.pnpm
+    , pkg-config ? pkgConfigPkg
+    , ...
+    }@attrs:
+    let
+      nativeBuildInputs = [
+        nodejs
+        pnpm
+        pkg-config
+      ] ++ extraBuildInputs;
+    in
+    stdenv.mkDerivation (
+      recursiveUpdate
+        (rec {
+          inherit src name nativeBuildInputs;
+
+          configurePhase = ''
+            export HOME=$NIX_BUILD_TOP # Some packages need a writable HOME
+            export npm_config_nodedir=${nodejs}
+
+            runHook preConfigure
+
+            ${if installInPlace
+              then passthru.nodeModules.buildPhase
+              else ''
+                ${if !copyNodeModules
+                  then "ln -s"
+                  else "cp -r"
+                } ${passthru.nodeModules}/node_modules node_modules
+              ''
+            }
+
+            runHook postConfigure
+          '';
+
+          buildPhase = ''
+            runHook preBuild
+
+            pnpm run ${script}
+
+            runHook postBuild
+          '';
+
+          installPhase = ''
+            runHook preInstall
+
+            ${if distDir == "." then "cp -r" else "mv"} ${distDir} $out
+
+            runHook postInstall
+          '';
+
+          passthru =
+            let
+              processResult = processLockfile { inherit registry noDevDependencies; lockfile = pnpmLockYaml; };
+            in
+            {
+              inherit attrs;
+
+              patchedLockfile = processResult.patchedLockfile;
+              patchedLockfileYaml = writeText "pnpm-lock.yaml" (toJSON passthru.patchedLockfile);
+
+              pnpmStore = runCommand "${name}-pnpm-store"
+                {
+                  nativeBuildInputs = [ nodejs pnpm ];
+                } ''
+                mkdir -p $out
+
+                store=$(pnpm store path)
+                mkdir -p $(dirname $store)
+                ln -s $out $(pnpm store path)
+
+                pnpm store add ${concatStringsSep " " (unique processResult.dependencyTarballs)}
+              '';
+
+              nodeModules = stdenv.mkDerivation {
+                name = "${name}-node-modules";
+
+                inherit nativeBuildInputs;
+
+                unpackPhase = concatStringsSep "\n"
+                  (
+                    map
+                      (v:
+                        let
+                          nv = if isAttrs v then v else { name = "."; value = v; };
+                        in
+                        "cp -vr ${nv.value} ${nv.name}"
+                      )
+                      ([
+                        { name = "package.json"; value = packageJSON; }
+                        { name = "pnpm-lock.yaml"; value = passthru.patchedLockfileYaml; }
+                      ] ++ extraNodeModuleSources)
+                  );
+
+                buildPhase = ''
+                  export HOME=$NIX_BUILD_TOP # Some packages need a writable HOME
+
+                  store=$(pnpm store path)
+                  mkdir -p $(dirname $store)
+
+                  cp -f ${passthru.patchedLockfileYaml} pnpm-lock.yaml
+
+                  # solve pnpm: EACCES: permission denied, copyfile '/build/.pnpm-store
+                  ${if !copyPnpmStore
+                    then "ln -s"
+                    else "cp -RL"
+                  } ${passthru.pnpmStore} $(pnpm store path)
+
+                  ${lib.optionalString copyPnpmStore "chmod -R +w $(pnpm store path)"}
+
+                  ${concatStringsSep "\n" (
+                    mapAttrsToList
+                      (n: v: ''export ${n}="${v}"'')
+                      installEnv
+                  )}
+
+                  pnpm install ${optionalString noDevDependencies "--prod "}--frozen-lockfile --offline
+                '';
+
+                installPhase = ''
+                  mkdir -p $out
+                  cp -r node_modules/. $out/node_modules
+                '';
+              };
+            };
+
+        })
+        (attrs // { extraNodeModuleSources = null; installEnv = null; })
+    );
+}
+
diff --git a/pkgs/by-name/up/upsnap/mk-pnpm-package/lockfile.nix b/pkgs/by-name/up/upsnap/mk-pnpm-package/lockfile.nix
new file mode 100644
index 000000000000..8383b6a332f5
--- /dev/null
+++ b/pkgs/by-name/up/upsnap/mk-pnpm-package/lockfile.nix
@@ -0,0 +1,126 @@
+# source is <https://github.com/nzbr/pnpm2nix-nzbr/blob/main/lockfile.nix>
+
+{ lib
+, runCommand
+, remarshal
+, fetchurl
+, ...
+}:
+
+with lib;
+rec {
+
+  parseLockfile = lockfile: builtins.fromJSON (readFile (runCommand "toJSON" { } "${remarshal}/bin/yaml2json ${lockfile} $out"));
+
+  processLockfile = { registry, lockfile, noDevDependencies }:
+    let
+      splitVersion = name: splitString "@" (head (splitString "(" name));
+      getVersion = name: last (splitVersion name);
+      withoutVersion = name: concatStringsSep "@" (init (splitVersion name));
+      switch = options:
+        if ((length options) == 0)
+        then throw "No matching case found!"
+        else
+          if ((head options).case or true)
+          then (head options).result
+          else switch (tail options);
+      mkTarball = pkg: contents:
+        runCommand "${last (init (splitString "/" (head (splitString "(" pkg))))}.tgz" { } ''
+          tar -czf $out -C ${contents} .
+        '';
+      findTarball = n: v:
+        switch [
+          {
+            case = (v.resolution.type or "") == "git";
+            result =
+              mkTarball n (
+                fetchGit {
+                  url = v.resolution.repo;
+                  rev = v.resolution.commit;
+                  shallow = true;
+                }
+              );
+          }
+          {
+            case = hasAttrByPath [ "resolution" "tarball" ] v && hasAttrByPath [ "resolution" "integrity" ] v;
+            result = fetchurl {
+              url = v.resolution.tarball;
+              ${head (splitString "-" v.resolution.integrity)} = v.resolution.integrity;
+            };
+          }
+          {
+            case = hasPrefix "https://codeload.github.com" (v.resolution.tarball or "");
+            result =
+              let
+                m = strings.match "https://codeload.github.com/([^/]+)/([^/]+)/tar\\.gz/([a-f0-9]+)" v.resolution.tarball;
+              in
+              mkTarball n (
+                fetchGit {
+                  url = "https://github.com/${elemAt m 0}/${elemAt m 1}";
+                  rev = (elemAt m 2);
+                  shallow = true;
+                }
+              );
+          }
+          {
+            case = (v ? id);
+            result =
+              let
+                split = splitString "/" v.id;
+              in
+              mkTarball n (
+                fetchGit {
+                  url = "https://${concatStringsSep "/" (init split)}.git";
+                  rev = (last split);
+                  shallow = true;
+                }
+              );
+          }
+          {
+            case = hasPrefix "/" n;
+            result =
+              let
+                name = withoutVersion n;
+                baseName = last (splitString "/" (withoutVersion n));
+                version = getVersion n;
+              in
+              fetchurl {
+                url = "${registry}/${name}/-/${baseName}-${version}.tgz";
+                ${head (splitString "-" v.resolution.integrity)} = v.resolution.integrity;
+              };
+          }
+        ];
+    in
+    {
+      dependencyTarballs =
+        unique (
+          mapAttrsToList
+            findTarball
+            (filterAttrs
+              (n: v: !noDevDependencies || !(v.dev or false))
+              (parseLockfile lockfile).packages
+            )
+        );
+
+      patchedLockfile =
+        let
+          orig = parseLockfile lockfile;
+        in
+        orig // {
+          packages = mapAttrs
+            (n: v:
+              v // (
+                if noDevDependencies && (v.dev or false)
+                then { resolution = { }; }
+                else {
+                  resolution.tarball = "file:${findTarball n v}";
+                }
+              )
+            )
+            orig.packages;
+
+        };
+    };
+
+}
+
diff --git a/pkgs/by-name/up/upsnap/package.nix b/pkgs/by-name/up/upsnap/package.nix
new file mode 100644
index 000000000000..fdd627959c9b
--- /dev/null
+++ b/pkgs/by-name/up/upsnap/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  callPackage,
+  fetchFromGitHub,
+  mkPnpmPackage ? ((callPackage ./mk-pnpm-package/derivation.nix {}).mkPnpmPackage),
+}: let
+  src = fetchFromGitHub {
+    owner = "seriousm4x";
+    repo = "UpSnap";
+    rev = "b05cf7a4852e818703135871c17d97635ab65c28";
+    hash = "sha256-mZdW6yljYOBaWeN3d3qhV9YDyJeIohybg6j81wJ5SCo=";
+  };
+  version = "4.2.7";
+in
+  buildGoModule {
+    vendorHash = "sha256-K+RMedWT0rR3v/f2e5gP61WffBA2Cy3TDpUhwIiF3gY=";
+    pname = "upsnap";
+    version = version;
+
+    src = builtins.path {path = "${src}/backend";};
+
+    preBuild = let
+      frontend = mkPnpmPackage {
+        src = builtins.path {path = "${src}/frontend";};
+        distDir = ".";
+      };
+    in ''
+      cp -r ${frontend}/build/* ./pb_public
+    '';
+
+    checkPhase = ''
+      runHook preCheck
+      runHook postCheck
+    '';
+
+    CGO_ENABLED = "0";
+
+    meta = with lib; {
+      description = "A simple wake on lan web app";
+      homepage = "https://github.com/seriousm4x/UpSnap";
+      license = licenses.mit;
+      maintainers = with maintainers; ["doosty"];
+      mainProgram = "upsnap";
+      platforms = platforms.all;
+    };
+  }
