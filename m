From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] pulumiPackages: format with nixfmt
Date: Mon, 03 Mar 2025 17:03:53 +0000
Message-ID: <386789.patch.9e91d8901222@nixpkgs.nixlore.dev>
In-Reply-To: <386789@nixpkgs.nixlore.dev>
References: <386789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386789/commits/9e91d890122239cfdf03dc694330e4fcf09620a2
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pu/pulumi/extra/mk-pulumi-package.nix     | 188 +++++++++++-------
 1 file changed, 119 insertions(+), 69 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix b/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
index 5c5e9c687469..9981bb8d2251 100644
--- a/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
+++ b/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
@@ -1,42 +1,69 @@
-{ buildGoModule
-, fetchFromGitHub
-, python3Packages
+{
+  buildGoModule,
+  fetchFromGitHub,
+  python3Packages,
 }:
 let
   mkBasePackage =
-    { pname
-    , src
-    , version
-    , vendorHash
-    , cmd
-    , extraLdflags
-    , env
-    , ...
-    }@args: buildGoModule (rec {
-      inherit pname src vendorHash version env;
-
-      sourceRoot = "${src.name}/provider";
-
-      subPackages = [ "cmd/${cmd}" ];
-
-      doCheck = false;
-
-      ldflags = [
-        "-s"
-        "-w"
-      ] ++ extraLdflags;
-    } // args);
+    {
+      pname,
+      src,
+      version,
+      vendorHash,
+      cmd,
+      extraLdflags,
+      env,
+      ...
+    }@args:
+    buildGoModule (
+      rec {
+        inherit
+          pname
+          src
+          vendorHash
+          version
+          env
+          ;
+
+        sourceRoot = "${src.name}/provider";
+
+        subPackages = [ "cmd/${cmd}" ];
+
+        doCheck = false;
+
+        ldflags = [
+          "-s"
+          "-w"
+        ] ++ extraLdflags;
+      }
+      // args
+    );
 
   mkPythonPackage =
-    { meta
-    , pname
-    , src
-    , version
-    , ...
-    }: python3Packages.callPackage
-      ({ buildPythonPackage, pythonOlder, parver, pip, pulumi, semver, setuptools }:
+    {
+      meta,
+      pname,
+      src,
+      version,
+      ...
+    }:
+    python3Packages.callPackage (
+      {
+        buildPythonPackage,
+        pythonOlder,
+        parver,
+        pip,
+        pulumi,
+        semver,
+        setuptools,
+      }:
       buildPythonPackage {
-        inherit pname meta src version;
+        inherit
+          pname
+          meta
+          src
+          version
+          ;
         format = "pyproject";
 
         disabled = pythonOlder "3.7";
@@ -77,61 +104,84 @@ let
         pythonImportsCheck = [
           (builtins.replaceStrings [ "-" ] [ "_" ] pname)
         ];
-      })
-      { };
+      }
+    ) { };
 in
-{ owner
-, repo
-, rev
-, version
-, hash
-, vendorHash
-, cmdGen
-, cmdRes
-, extraLdflags
-, env ? { }
-, meta
-, fetchSubmodules ? false
-, ...
+{
+  owner,
+  repo,
+  rev,
+  version,
+  hash,
+  vendorHash,
+  cmdGen,
+  cmdRes,
+  extraLdflags,
+  env ? { },
+  meta,
+  fetchSubmodules ? false,
+  ...
 }@args:
 let
   src = fetchFromGitHub {
     name = "source-${repo}-${rev}";
-    inherit owner repo rev hash fetchSubmodules;
+    inherit
+      owner
+      repo
+      rev
+      hash
+      fetchSubmodules
+      ;
   };
 
   pulumi-gen = mkBasePackage rec {
-    inherit src version vendorHash extraLdflags env;
+    inherit
+      src
+      version
+      vendorHash
+      extraLdflags
+      env
+      ;
 
     cmd = cmdGen;
     pname = cmdGen;
   };
 in
-mkBasePackage ({
-  inherit meta src version vendorHash extraLdflags env;
+mkBasePackage (
+  {
+    inherit
+      meta
+      src
+      version
+      vendorHash
+      extraLdflags
+      env
+      ;
 
-  pname = repo;
+    pname = repo;
 
-  nativeBuildInputs = [
-    pulumi-gen
-  ];
+    nativeBuildInputs = [
+      pulumi-gen
+    ];
 
-  cmd = cmdRes;
+    cmd = cmdRes;
 
-  postConfigure = ''
-    pushd ..
+    postConfigure = ''
+      pushd ..
 
-    chmod +w sdk/
-    ${cmdGen} schema
+      chmod +w sdk/
+      ${cmdGen} schema
 
-    popd
+      popd
 
-    VERSION=v${version} go generate cmd/${cmdRes}/main.go
-  '';
+      VERSION=v${version} go generate cmd/${cmdRes}/main.go
+    '';
 
-  passthru.sdks.python = mkPythonPackage {
-    inherit meta src version;
+    passthru.sdks.python = mkPythonPackage {
+      inherit meta src version;
 
-    pname = repo;
-  };
-} // args)
+      pname = repo;
+    };
+  }
+  // args
+)
