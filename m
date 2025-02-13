From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lush-nvim: fix package
Date: Thu, 13 Feb 2025 19:49:27 +0000
Message-ID: <381831.rc1955126647@nixpkgs.nixlore.dev>
In-Reply-To: <381831.rc1955087770@nixpkgs.nixlore.dev>
References: <381831@nixpkgs.nixlore.dev> <381831.rc1955087770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381831#discussion_r1955126647
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -517,9 +517,14 @@ in
>      meta.broken = stdenv.hostPlatform.isDarwin;
>    });
>  
> -  lush-nvim = prev.lush-nvim.overrideAttrs (drv: {
> +  lush-nvim = prev.lush-nvim.overrideAttrs {
>      doCheck = false;
> -  });
> +    postInstall = ''

Sometimes I end up overriding a package that is either already overridden or uses a builder that encourages using the hooks in the base package impl.

My point was we can safely assume that that isn't the case here, which you've confirmed 👌
