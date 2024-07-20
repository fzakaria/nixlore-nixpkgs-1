From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add getFirstOutput
Date: Sat, 20 Jul 2024 23:42:00 +0000
Message-ID: <327114.rc1685552343@nixpkgs.nixlore.dev>
In-Reply-To: <327114.rc1685533929@nixpkgs.nixlore.dev>
References: <327114@nixpkgs.nixlore.dev> <327114.rc1685533929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327114#discussion_r1685552343
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1798,6 +1799,51 @@ rec {
> [...]
> +    ```nix
> +    getFirstOutput [ "include" "dev" ] pkgs.openssl
> +    => "/nix/store/00000000000000000000000000000000-openssl-1.0.1r-dev"
> +    ```
> +
> +    :::
> +  */
> +  getFirstOutput =

>  I’m surprised that there’s only one package without an out at all!

Maybe if I recursed I'd have found more

> a potential footgun

Yes, OTOH it's meant to be used internally to build other `getX` functions
