From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cudaPackages: drop some runfile dependencies and fix a few builds
Date: Tue, 05 Dec 2023 19:10:07 +0000
Message-ID: <272063.rc1416164997@nixpkgs.nixlore.dev>
In-Reply-To: <272063.patch.182e6b41d08d@nixpkgs.nixlore.dev>
References: <272063@nixpkgs.nixlore.dev> <272063.patch.182e6b41d08d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272063#discussion_r1416164997
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/extension.nix b/pkgs/development/compilers/cudatoolkit/extension.nix
> @@ -54,11 +54,28 @@ final: prev: let
> [...]
> +          # - the cuda_runtime.h header, which is in the dev output
> +          # - the dynamic library, which is in the lib output
> +          # - the static library, which is in the static output
> +          substitutions.cudartFlags = let cudart = final.cuda_cudart; in
> +            builtins.concatStringsSep " " (final.lib.optionals (final ? cuda_cudart) ([
> +              "-I${final.lib.getDev cudart}/include"
> +              "-L${final.lib.getLib cudart}/lib"
> +            ] ++ final.lib.optionals (builtins.elem "lib" cudart.outputs) [

```suggestion
            ] ++ final.lib.optionals (cudart ? static) [
```

you use the `static` output, so it seems odd you check for the `lib` output. (Recall that with the individually-packaged CUDA redistributables `lib` contains dynamic libraries and `static` contains static libraries.)
