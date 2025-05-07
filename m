From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Wed, 07 May 2025 20:16:45 +0000
Message-ID: <404973.rc2078427455@nixpkgs.nixlore.dev>
In-Reply-To: <404973.rc2078390336@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.rc2078390336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2078427455
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/fixups/default.nix b/pkgs/development/cuda-modules/fixups/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +in
> +foldlAttrs (
> +  acc: fileName: fileType:
> +  acc
> +  // optionalAttrs (fileType == "directory") {
> +    ${fileName} = mkFixups (./. + "/${fileName}");
> +  }
> +) { } (readDir ./.)

They inherit the one from the generic manifest builder:

```console
nix eval --impure --json .#cudaPackages.cuda_nvcc.override.__functionArgs
```

```json
{
  "autoAddCudaCompatRunpath": false,
  "autoAddDriverRunpath": false,
  "autoPatchelfHook": false,
  "backendStdenv": false,
  "callPackage": false,
  "cudaMajorMinorVersion": false,
  "featureRelease": false,
  "fetchurl": false,
  "fixups": false,
  "flags": false,
  "lib": false,
  "libPath": true,
  "markForCudatoolkitRootHook": false,
  "pname": false,
  "redistName": false,
  "redistribRelease": false,
  "stdenv": false
}
```

```console
nix eval --impure --json .#cudaPackages.cudnn.override.__functionArgs
```

```json
{
  "autoAddCudaCompatRunpath": false,
  "autoAddDriverRunpath": false,
  "autoPatchelfHook": false,
  "backendStdenv": false,
  "callPackage": false,
  "cudaMajorMinorVersion": false,
  "featureRelease": false,
  "fetchurl": false,
  "fixups": false,
  "flags": false,
  "lib": false,
  "libPath": true,
  "markForCudatoolkitRootHook": false,
  "pname": false,
  "redistName": false,
  "redistribRelease": false,
  "stdenv": false
}
```
