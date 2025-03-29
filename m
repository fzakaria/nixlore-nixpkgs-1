From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pulumiPackages: remove mkPulumiPackage helper
Date: Sat, 29 Mar 2025 01:59:52 +0000
Message-ID: <394166.patch.dd78ffe9d045@nixpkgs.nixlore.dev>
In-Reply-To: <394166@nixpkgs.nixlore.dev>
References: <394166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394166/commits/dd78ffe9d045dca1be2e1e16472efa25024fcffe
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pu/pulumi/extra/mk-pulumi-package.nix     | 188 ------------------
 pkgs/by-name/pu/pulumi/plugins.nix            |   1 -
 2 files changed, 189 deletions(-)
 delete mode 100644 pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix

diff --git a/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix b/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
deleted file mode 100644
index bdbe5f79f81f..000000000000
--- a/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
+++ /dev/null
@@ -1,188 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitHub,
-  python3Packages,
-}:
-let
-  mkBasePackage =
-    {
-      pname,
-      src,
-      version,
-      vendorHash,
-      cmd,
-      extraLdflags,
-      env,
-      ...
-    }@args:
-    buildGoModule (
-      rec {
-        inherit
-          pname
-          src
-          vendorHash
-          version
-          env
-          ;
-
-        sourceRoot = "${src.name}/provider";
-
-        subPackages = [ "cmd/${cmd}" ];
-
-        doCheck = false;
-
-        ldflags = [
-          "-s"
-          "-w"
-        ]
-        ++ extraLdflags;
-      }
-      // args
-    );
-
-  mkPythonPackage =
-    {
-      meta,
-      pname,
-      src,
-      version,
-      ...
-    }:
-    python3Packages.callPackage (
-      {
-        buildPythonPackage,
-        pythonOlder,
-        parver,
-        pip,
-        pulumi,
-        semver,
-        setuptools,
-      }:
-      buildPythonPackage {
-        inherit
-          pname
-          meta
-          src
-          version
-          ;
-        format = "pyproject";
-
-        disabled = pythonOlder "3.7";
-
-        sourceRoot = "${src.name}/sdk/python";
-
-        propagatedBuildInputs = [
-          parver
-          pulumi
-          semver
-          setuptools
-        ];
-
-        postPatch = ''
-          if [[ -e "pyproject.toml" ]]; then
-            sed -i \
-              -e 's/^  version = .*/  version = "${version}"/g' \
-              pyproject.toml
-          else
-            sed -i \
-               -e 's/^VERSION = .*/VERSION = "${version}"/g' \
-               -e 's/^PLUGIN_VERSION = .*/PLUGIN_VERSION = "${version}"/g' \
-               setup.py
-          fi
-        '';
-
-        # Auto-generated; upstream does not have any tests.
-        # Verify that the version substitution works
-        checkPhase = ''
-          runHook preCheck
-
-          ${pip}/bin/pip show "${pname}" | grep "Version: ${version}" > /dev/null \
-            || (echo "ERROR: Version substitution seems to be broken"; exit 1)
-
-          runHook postCheck
-        '';
-
-        pythonImportsCheck = [
-          (builtins.replaceStrings [ "-" ] [ "_" ] pname)
-        ];
-      }
-    ) { };
-in
-{
-  owner,
-  repo,
-  rev,
-  version,
-  hash,
-  vendorHash,
-  cmdGen,
-  cmdRes,
-  extraLdflags,
-  env ? { },
-  meta,
-  fetchSubmodules ? false,
-  ...
-}@args:
-let
-  src = fetchFromGitHub {
-    name = "source-${repo}-${rev}";
-    inherit
-      owner
-      repo
-      rev
-      hash
-      fetchSubmodules
-      ;
-  };
-
-  pulumi-gen = mkBasePackage rec {
-    inherit
-      src
-      version
-      vendorHash
-      extraLdflags
-      env
-      ;
-
-    cmd = cmdGen;
-    pname = cmdGen;
-  };
-in
-mkBasePackage (
-  {
-    inherit
-      meta
-      src
-      version
-      vendorHash
-      extraLdflags
-      env
-      ;
-
-    pname = repo;
-
-    nativeBuildInputs = [
-      pulumi-gen
-    ];
-
-    cmd = cmdRes;
-
-    postConfigure = ''
-      pushd ..
-
-      chmod +w sdk/
-      ${cmdGen} schema
-
-      popd
-
-      VERSION=v${version} go generate cmd/${cmdRes}/main.go
-    '';
-
-    passthru.sdks.python = mkPythonPackage {
-      inherit meta src version;
-
-      pname = repo;
-    };
-  }
-  // args
-)
diff --git a/pkgs/by-name/pu/pulumi/plugins.nix b/pkgs/by-name/pu/pulumi/plugins.nix
index 194d8483c1e5..112dd5eed348 100644
--- a/pkgs/by-name/pu/pulumi/plugins.nix
+++ b/pkgs/by-name/pu/pulumi/plugins.nix
@@ -8,7 +8,6 @@
 makeScopeWithSplicing' {
   otherSplices = generateSplicesForMkScope attributePathToSplice;
   extra = self: {
-    mkPulumiPackage = self.callPackage ./extra/mk-pulumi-package.nix { };
     testResourceSchema = self.callPackage ./extra/test-resource-schema.nix { };
     pulumiTestHook = ./extra/pulumi-test-hook.sh;
   };
