From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.triton: fix torch.compile
Date: Wed, 01 Jan 2025 17:50:36 +0000
Message-ID: <369495.rc1900438281@nixpkgs.nixlore.dev>
In-Reply-To: <369495.patch.2586c3adf756@nixpkgs.nixlore.dev>
References: <369495@nixpkgs.nixlore.dev> <369495.patch.2586c3adf756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369495#discussion_r1900438281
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

This was previously handled by `pkgs/development/python-modules/triton/0002-nvidia-amd-driver-short-circuit-before-ldconfig.patch`, you running into this error again means that patch is insufficient now. I think we should update the patch instead of extending `postPatch`
