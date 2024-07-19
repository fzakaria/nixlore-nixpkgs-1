From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chicken: 5.3.0 -> 5.4.0
Date: Fri, 19 Jul 2024 00:48:39 +0000
Message-ID: <328009.rc1683637662@nixpkgs.nixlore.dev>
In-Reply-To: <328009.rc1683531252@nixpkgs.nixlore.dev>
References: <328009@nixpkgs.nixlore.dev> <328009.rc1683531252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328009#discussion_r1683637662
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -166,6 +165,46 @@ in
> [...]
> +      '';
> +    };
> +  math = old: pkg: {
> +    # define-values is used but not imported
> +    # some breaking change happened now it needs to be done
> +    # explicitly?
> +    preBuild = ''
> +      find . ! \( -path ./.git -prune \) -type f | xargs sed -i 's/only chicken.base/only chicken.base define-values/'

Whoops, it didn't go through the first time, I don't know why :/, it's in there now
