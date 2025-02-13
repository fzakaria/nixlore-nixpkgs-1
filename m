From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lush-nvim: fix package
Date: Thu, 13 Feb 2025 19:26:36 +0000
Message-ID: <381831.rc1955097156@nixpkgs.nixlore.dev>
In-Reply-To: <381831.rc1955087770@nixpkgs.nixlore.dev>
References: <381831@nixpkgs.nixlore.dev> <381831.rc1955087770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381831#discussion_r1955097156
X-GitHub-Login: khaneliman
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

There's isn't an existing `postInstall`. Normal operations are done in the `installPhase` and you can hook additional behavior in `pre/post`. https://github.com/NixOS/nixpkgs/blob/848d5cf061270519802a8ed76a9d9727ce235d10/pkgs/development/interpreters/lua-5/build-luarocks-package.nix#L212-L230
