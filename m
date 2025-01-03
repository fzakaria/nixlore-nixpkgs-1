From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.triton: fix torch.compile
Date: Fri, 03 Jan 2025 21:59:34 +0000
Message-ID: <369495.rc1902198620@nixpkgs.nixlore.dev>
In-Reply-To: <369495.patch.2586c3adf756@nixpkgs.nixlore.dev>
References: <369495@nixpkgs.nixlore.dev> <369495.patch.2586c3adf756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369495#discussion_r1902198620
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -69,20 +69,32 @@ buildPythonPackage {
> [...]
> +    # CUDA 12.6 (the current default/max) tops out at PTXAS version 8.5.
> +    # NOTE: This is fixed in `master`:
> +    # https://github.com/triton-lang/triton/commit/f48dbc1b106c93144c198fbf3c4f30b2aab9d242
> +    + ''
> +      substituteInPlace "$NIX_BUILD_TOP/$sourceRoot/third_party/nvidia/backend/compiler.py" \
> +        --replace-fail \
> +          'return 80 + minor' \
> +          'return 80 + (minor if minor <= 5 else 5)'

Side note: `min(minor, 5)`
