From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tensorflow: rename generated wheel from tensorflow_cpu to tensorflow
Date: Fri, 29 Nov 2024 23:00:35 +0000
Message-ID: <359605.rc1863982766@nixpkgs.nixlore.dev>
In-Reply-To: <359605.rc1863801014@nixpkgs.nixlore.dev>
References: <359605@nixpkgs.nixlore.dev> <359605.rc1863801014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359605#discussion_r1863982766
X-GitHub-Login: SomeoneSerge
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

I'm confused by the thread, but you could also just make the bash part more generic.
E.g. if you could test if `tensorflow-"$version".dist-info` already exists and exit the branch early.

Also I've no idea what the compatibility story, but from the comprehensibility PoV I think scoping like `(cd ...; do stuff)` is obviously clearer than `pushd ... ; do stuff; popd`
