From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] cuda-modules: fixed output derivations and new modules
Date: Tue, 28 May 2024 22:18:25 +0000
Message-ID: <306172.c2136195506@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172#issuecomment-2136195506
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of
```console
nixpkgs-review pr 306172 --extra-nixpkgs-config '{
  allowAliases = false;
  allowUnfree = true;
  allowBroken = false;
  checkMeta = true;
  cudaSupport =
    let
      support = builtins.getEnv "CUDA_SUPPORT";
    in
    if support == "true" then
      true
    else if support == "false" then
      false
    else
      builtins.throw "CUDA_SUPPORT must be set to 'true' or 'false'";
  cudaCapabilities =
    let
      capability = builtins.getEnv "CUDA_CAPABILITY";
    in
    if capability == "" then [ ] else [ capability ];
  packageOverrides =
    pkgs:
    let
      inherit (pkgs.lib.attrsets) genAttrs;

      usesRequireFileOverrides =
        let
          names = [
            "airwave"
            "alephone-apotheosis-x"
            "andyetitmoves"
            "ciscoPacketTracer7"
            "ciscoPacketTracer8"
            "citrix_workspace"
            "citrix_workspace_23_11_0"
            "citrix_workspace_23_09_0"
            "citrix_workspace_24_02_0"
            "d1x-rebirth-full"
            "d2x-rebirth-full"
            "displaylink"
            "dxx-rebirth"
            "everspace"
            "houdini"
            "iaca_2_1"
            "iaca"
            "ib-tws"
            "ios-cross-compile"
            "javacard-devkit"
            "keeperrl"
            "kinect-audio-setup"
            "koboredux"
            "lattice-diamond"
            "liquidfun"
            "mathematica-cuda"
            "mathematica-webdoc-cuda"
            "mathematica-webdoc"
            "mathematica"
            "mathematica10"
            "mathematica11"
            "mathematica9"
            "oraclejdk"
            "oraclejdk11"
            "oraclejdk8"
            "oraclejre"
            "oraclejre8"
            "pixinsight"
            "planetary_annihilation"
            "rcu"
            "realvnc-vnc-viewer"
            "sm64ex-coop"
            "sm64ex"
            "snapdragon-profiler"
            "sqldeveloper"
            "upwork"
            "uqm"
            "ut1999"
            "vessel"
            "wechat-uos"
            "wolfram-engine"
            "wonderdraft"
            "worldofgoo"
            "wtk"
          ];
        in
        genAttrs names (
          name:
          builtins.trace "Setting meta.broken = true: ${name}" pkgs.${name}.overrideAttrs (prevAttrs: {
            meta = prevAttrs.meta or { } // {
              broken = true;
            };
          })
        );

      longCheckPhasePythonOverrides.pythonPackagesExtensions =
        let
          names = [
            "apricot-select"
            "botorch"
            "gpytorch"
            "linear-operator"
            "pgmpy"
          ];
        in
        [
          (
            _: prev:
            genAttrs names (
              name:
              builtins.trace "Setting doCheck = false: ${name}" prev.${name}.overridePythonAttrs {
                doCheck = false;
              }
            )
          )
        ];
    in
    usesRequireFileOverrides // longCheckPhasePythonOverrides;
}'
```run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  100 packages built:

- cudaPackages.backendStdenv
- cudaPackages.cudatoolkit-legacy-runfile
- cudaPackages.cudatoolkit-legacy-runfile.doc
- cudaPackages.cudatoolkit-legacy-runfile.lib
- cudaPackages.markForCudatoolkitRootHook
- cudaPackages.setupCudaHook
- cudaPackages_10.cudatoolkit (cudaPackages_10.cudatoolkit-legacy-runfile)
- cudaPackages_10.cudatoolkit.doc (cudaPackages_10.cudatoolkit-legacy-runfile.doc)
- cudaPackages_10.cudatoolkit.lib (cudaPackages_10.cudatoolkit-legacy-runfile.lib)
- cudaPackages_10.markForCudatoolkitRootHook
- cudaPackages_10.saxpy
- cudaPackages_10.setupCudaHook
- cudaPackages_10_0.backendStdenv
- cudaPackages_10_0.cudatoolkit (cudaPackages_10_0.cudatoolkit-legacy-runfile)
- cudaPackages_10_0.cudatoolkit.doc (cudaPackages_10_0.cudatoolkit-legacy-runfile.doc)
- cudaPackages_10_0.cudatoolkit.lib (cudaPackages_10_0.cudatoolkit-legacy-runfile.lib)
- cudaPackages_10_0.markForCudatoolkitRootHook
- cudaPackages_10_0.saxpy
- cudaPackages_10_0.setupCudaHook
- cudaPackages_10_1.backendStdenv
- cudaPackages_10_1.cudatoolkit (cudaPackages_10_1.cudatoolkit-legacy-runfile)
- cudaPackages_10_1.cudatoolkit.doc (cudaPackages_10_1.cudatoolkit-legacy-runfile.doc)
- cudaPackages_10_1.cudatoolkit.lib (cudaPackages_10_1.cudatoolkit-legacy-runfile.lib)
- cudaPackages_10_1.markForCudatoolkitRootHook
- cudaPackages_10_1.saxpy
- cudaPackages_10_1.setupCudaHook
- cudaPackages_11.cudatoolkit-legacy-runfile
- cudaPackages_11.cudatoolkit-legacy-runfile.doc
- cudaPackages_11.cudatoolkit-legacy-runfile.lib
- cudaPackages_11.markForCudatoolkitRootHook
- cudaPackages_11.setupCudaHook
- cudaPackages_11_0.backendStdenv
- cudaPackages_11_0.cudatoolkit (cudaPackages_11_0.cudatoolkit-legacy-runfile)
- cudaPackages_11_0.cudatoolkit.doc (cudaPackages_11_0.cudatoolkit-legacy-runfile.doc)
- cudaPackages_11_0.cudatoolkit.lib (cudaPackages_11_0.cudatoolkit-legacy-runfile.lib)
- cudaPackages_11_0.markForCudatoolkitRootHook
- cudaPackages_11_0.saxpy
- cudaPackages_11_0.setupCudaHook
- cudaPackages_11_1.backendStdenv (cudaPackages_11_2.backendStdenv ,cudaPackages_11_3.backendStdenv ,cudaPackages_11_4.backendStdenv ,cudaPackages_11_5.backendStdenv)
- cudaPackages_11_1.cudatoolkit (cudaPackages_11_1.cudatoolkit-legacy-runfile)
- cudaPackages_11_1.cudatoolkit.doc (cudaPackages_11_1.cudatoolkit-legacy-runfile.doc)
- cudaPackages_11_1.cudatoolkit.lib (cudaPackages_11_1.cudatoolkit-legacy-runfile.lib)
- cudaPackages_11_1.markForCudatoolkitRootHook
- cudaPackages_11_1.saxpy
- cudaPackages_11_1.setupCudaHook
- cudaPackages_11_2.cudatoolkit (cudaPackages_11_2.cudatoolkit-legacy-runfile)
- cudaPackages_11_2.cudatoolkit.doc (cudaPackages_11_2.cudatoolkit-legacy-runfile.doc)
- cudaPackages_11_2.cudatoolkit.lib (cudaPackages_11_2.cudatoolkit-legacy-runfile.lib)
- cudaPackages_11_2.markForCudatoolkitRootHook
- cudaPackages_11_2.saxpy
- cudaPackages_11_2.setupCudaHook
- cudaPackages_11_3.cudatoolkit (cudaPackages_11_3.cudatoolkit-legacy-runfile)
- cudaPackages_11_3.cudatoolkit.doc (cudaPackages_11_3.cudatoolkit-legacy-runfile.doc)
- cudaPackages_11_3.cudatoolkit.lib (cudaPackages_11_3.cudatoolkit-legacy-runfile.lib)
- cudaPackages_11_3.markForCudatoolkitRootHook
- cudaPackages_11_3.saxpy
- cudaPackages_11_3.setupCudaHook
- cudaPackages_11_4.cudatoolkit-legacy-runfile
- cudaPackages_11_4.cudatoolkit-legacy-runfile.doc
- cudaPackages_11_4.cudatoolkit-legacy-runfile.lib
- cudaPackages_11_4.markForCudatoolkitRootHook
- cudaPackages_11_4.setupCudaHook
- cudaPackages_11_5.cudatoolkit-legacy-runfile
- cudaPackages_11_5.cudatoolkit-legacy-runfile.doc
- cudaPackages_11_5.cudatoolkit-legacy-runfile.lib
- cudaPackages_11_5.markForCudatoolkitRootHook
- cudaPackages_11_5.setupCudaHook
- cudaPackages_11_6.backendStdenv (cudaPackages_11_7.backendStdenv)
- cudaPackages_11_6.cudatoolkit-legacy-runfile
- cudaPackages_11_6.cudatoolkit-legacy-runfile.doc
- cudaPackages_11_6.cudatoolkit-legacy-runfile.lib
- cudaPackages_11_6.markForCudatoolkitRootHook
- cudaPackages_11_6.setupCudaHook
- cudaPackages_11_7.cudatoolkit-legacy-runfile
- cudaPackages_11_7.cudatoolkit-legacy-runfile.doc
- cudaPackages_11_7.cudatoolkit-legacy-runfile.lib
- cudaPackages_11_7.markForCudatoolkitRootHook
- cudaPackages_11_7.setupCudaHook
- cudaPackages_12_0.backendStdenv (cudaPackages_12_1.backendStdenv ,cudaPackages_12_2.backendStdenv ,cudaPackages_12_3.backendStdenv)
- cudaPackages_12_0.cudatoolkit-legacy-runfile
- cudaPackages_12_0.cudatoolkit-legacy-runfile.doc
- cudaPackages_12_0.cudatoolkit-legacy-runfile.lib
- cudaPackages_12_0.markForCudatoolkitRootHook
- cudaPackages_12_0.setupCudaHook
- cudaPackages_12_1.cudatoolkit-legacy-runfile
- cudaPackages_12_1.cudatoolkit-legacy-runfile.doc
- cudaPackages_12_1.cudatoolkit-legacy-runfile.lib
- cudaPackages_12_1.markForCudatoolkitRootHook
- cudaPackages_12_1.setupCudaHook
- cudaPackages_12_2.cudatoolkit-legacy-runfile
- cudaPackages_12_2.cudatoolkit-legacy-runfile.doc
- cudaPackages_12_2.cudatoolkit-legacy-runfile.lib
- cudaPackages_12_2.markForCudatoolkitRootHook
- cudaPackages_12_2.setupCudaHook
- cudaPackages_12_3.cudatoolkit-legacy-runfile
- cudaPackages_12_3.cudatoolkit-legacy-runfile.doc
- cudaPackages_12_3.cudatoolkit-legacy-runfile.lib
- cudaPackages_12_3.markForCudatoolkitRootHook
- cudaPackages_12_3.setupCudaHook
- nvidia-optical-flow-sdk
