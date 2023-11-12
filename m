From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: Suppress spammy warnings
Date: Sun, 12 Nov 2023 10:48:23 +0000
Message-ID: <266995.rc1390382499@nixpkgs.nixlore.dev>
In-Reply-To: <266995.rc1390365768@nixpkgs.nixlore.dev>
References: <266995@nixpkgs.nixlore.dev> <266995.rc1390365768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266995#discussion_r1390382499
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -150,6 +150,8 @@ in buildPythonPackage rec {
>      # Propagate CUPTI to Kineto by overriding the search path with environment variables.
>      # https://github.com/pytorch/pytorch/pull/108847
>      ./pytorch-pr-108847.patch
> +  ] ++ lib.optionals rocmSupport [
> +    ./0000-rocm-suppress-spammy-warnings.patch

Thanks for pointing that out!
