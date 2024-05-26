From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Sun, 26 May 2024 13:48:52 +0000
Message-ID: <312268.rc1615207423@nixpkgs.nixlore.dev>
In-Reply-To: <312268.rc1615203848@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev> <312268.rc1615203848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#discussion_r1615207423
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -110,6 +110,18 @@ in
> [...]
> +      type = lib.types.listOf lib.types.package;
> +      default = config.fonts.packages;
> +      defaultText = lib.literalExpression "fonts.packages";
> +      example = lib.literalExpression "with pkgs; [ source-han-sans ]";
> +      description = ''
> +        Font packages to use in Steam.
> +
> +        Defaults to system fonts, but could be overridden to use other fonts — useful for users who would like to customize CJK fonts used in Steam. According to the [upstream issue](https://github.com/ValveSoftware/steam-for-linux/issues/10422#issuecomment-1944396010), steam only follows the fontconfig in user's home.

Sorry, my English is poor. But I think we do need to notice users somewhere.

The Steam's behavior is irregular(not read system-side fontconfig). Users may not notice that.  They may not use `home-manager` or these things to config user-side fontconfig, and just believe that steam don't follows fontconfig at all. Then they may use varity kinds of hack to fix it in a worse way.

For example, introducing the whole `fonts.packages` to Steam without user-side fontconfig seems to broken the Japanese if they install a 「草书」font, or something even weirder happens in other languages.

related discussion: https://github.com/NixOS/nixpkgs/pull/302862#issuecomment-2046308403

CJK fonts and display are indeed a very difficult problem. Apart from the speakers of the language themselves, even we don't know how to satisfy each other, or what problems the fonts we use will cause for each other.
