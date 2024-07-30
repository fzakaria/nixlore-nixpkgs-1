From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.av: 11.0.0 -> 12.3.0, refactor, adopt
Date: Tue, 30 Jul 2024 14:26:13 +0000
Message-ID: <317556.rc1697067914@nixpkgs.nixlore.dev>
In-Reply-To: <317556.patch.38c5c5044d08@nixpkgs.nixlore.dev>
References: <317556@nixpkgs.nixlore.dev> <317556.patch.38c5c5044d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317556#discussion_r1697067914
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/av/default.nix b/pkgs/development/python-modules/av/default.nix
> @@ -2,126 +2,73 @@
> [...]
>    preCheck = ''
> -    # ensure we import the built version
> +    # ensure we import the built package from $out
>      rm -r av
>    '';
>  
>    nativeCheckInputs = [
> +    pytestCheckHook

no need to move this
