From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.triton: fix torch.compile
Date: Fri, 03 Jan 2025 22:50:51 +0000
Message-ID: <369495.rc1902221492@nixpkgs.nixlore.dev>
In-Reply-To: <369495.rc1900438281@nixpkgs.nixlore.dev>
References: <369495@nixpkgs.nixlore.dev> <369495.rc1900438281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369495#discussion_r1902221492
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -69,20 +69,40 @@ buildPythonPackage {
> [...]
> +    ''
> +    # Patch the triton source to not use ldconfig.
> +    # https://github.com/triton-lang/triton/blob/2939d86fc5c4bbb64fd04fd5346a6dbed3bc3c85/third_party/nvidia/backend/driver.py#L27
> +    + ''
> +      substituteInPlace "$NIX_BUILD_TOP/$sourceRoot/third_party/nvidia/backend/driver.py" \
> +        --replace-fail \
> +          'libs = subprocess.check_output(["/sbin/ldconfig", "-p"]).decode()' \
> +          'libs = ""'

Ah, OK, I think I got it.

> My bad, it was failing because in my version of cuda-packages the stubs directory exists only in the stubs output; I was able to get it working without this change by getting the stubs output of cuda_cudart.

So the libcuda-related failure in `torch.compile` wasn't occurring with upstream cudaPackages, but with your next-gen cuda-packages?

And then the ptxas error was relevant to both?
