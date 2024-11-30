From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tensorflow: rename generated wheel from tensorflow_cpu to tensorflow
Date: Sat, 30 Nov 2024 00:52:52 +0000
Message-ID: <359605.rc1864017638@nixpkgs.nixlore.dev>
In-Reply-To: <359605.rc1863801014@nixpkgs.nixlore.dev>
References: <359605@nixpkgs.nixlore.dev> <359605.rc1863801014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359605#discussion_r1864017638
X-GitHub-Login: mweinelt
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

The idea is something like `if match "/_cpu/" src.url`. Like do an exact match for when we use CPU, without tying it to unrelated factors.
