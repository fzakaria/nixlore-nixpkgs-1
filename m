From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Fri, 27 Sep 2024 04:13:27 +0000
Message-ID: <342749.rc1777984355@nixpkgs.nixlore.dev>
In-Reply-To: <342749.patch.1f3ff9050131@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev> <342749.patch.1f3ff9050131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#discussion_r1777984355
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-utils/default.nix b/pkgs/development/python-modules/eth-utils/default.nix
> @@ -1,46 +1,61 @@
> [...]
> +  dependencies = [
>      eth-hash
>      eth-typing
>    ] ++ lib.optional (!isPyPy) cytoolz ++ lib.optional isPyPy toolz;
>  
>    nativeCheckInputs = [
>      hypothesis
> +    mypy

Is this actually used during tests? We don't want to run mypy to test typing.
