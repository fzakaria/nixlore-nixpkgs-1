From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tensorflow: rename generated wheel from tensorflow_cpu to tensorflow
Date: Fri, 29 Nov 2024 22:03:42 +0000
Message-ID: <359605.rc1863958092@nixpkgs.nixlore.dev>
In-Reply-To: <359605.rc1863801014@nixpkgs.nixlore.dev>
References: <359605@nixpkgs.nixlore.dev> <359605.rc1863801014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359605#discussion_r1863958092
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -141,73 +141,96 @@ buildPythonPackage {
> [...]
> -        ''}
> -      done
> -    '';
> +    # When using the cpu-only wheel, the final package will be named `tensorflow_cpu`.
> +    # Then, in each package requiring `tensorflow`, our pythonRuntimeDepsCheck will fail with:
> +    # importlib.metadata.PackageNotFoundError: No package metadata was found for tensorflow
> +    # Hence, we manually rename the package to `tensorflow`.
> +    lib.optionalString (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64 && (!cudaSupport))

Well, if you would have only `lib.optionalString (!cudaSupport)`, then the patching would occur on `aarch64-linux` (without enabling cuda support).
However, there is no `tensorflow_cpu` folder to move. It is already called `tensorflow` and thus the patch would fail:
```
mv: cannot stat 'tensorflow_cpu-2.18.0.dist-info': No such file or directory
```

The only case where you have a `tensorflow_cpu` to rename to `tensorflow` is when:
- You are on `x86_64-linux`
- cuda support is disabled (`cudaSupport = false`)
