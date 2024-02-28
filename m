From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poetry: 1.7.1 -> 1.8.1
Date: Wed, 28 Feb 2024 10:39:58 +0000
Message-ID: <291404.rc1505737490@nixpkgs.nixlore.dev>
In-Reply-To: <291404.patch.9f269d495c75@nixpkgs.nixlore.dev>
References: <291404@nixpkgs.nixlore.dev> <291404.patch.9f269d495c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291404#discussion_r1505737490
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/unwrapped.nix b/pkgs/tools/package-management/poetry/unwrapped.nix
> @@ -127,32 +113,14 @@ buildPythonPackage rec {
> [...]
> -    "test_prepare_directory_editable"
> -  ] ++ lib.optionals (pythonAtLeast "3.10") [
> -    # RuntimeError: 'auto_spec' might be a typo; use unsafe=True if this is intended
> -    "test_info_setup_complex_pep517_error"
> +  ];
> +
> +  pytestFlagsArray = [
> +    "-m 'not network'"

Good to see this more general approach to removing network-based tests. I just searched the Poetry repos and it seems that the poetry maintainers actively support adding this marker to relevant tests, so that should make maintenance easier for nixpkgs.
