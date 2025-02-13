From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lush-nvim: fix package
Date: Thu, 13 Feb 2025 19:18:59 +0000
Message-ID: <381831.rc1955087770@nixpkgs.nixlore.dev>
In-Reply-To: <381831.patch.84f2c0747bef@nixpkgs.nixlore.dev>
References: <381831@nixpkgs.nixlore.dev> <381831.patch.84f2c0747bef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381831#discussion_r1955087770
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

I'm assuming we don't need to concat with `old.postInstall or ""` because this is overriding an auto-generated package?
