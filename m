From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enable structuredAttrs for vimPlugins
Date: Fri, 23 Aug 2024 12:53:13 +0000
Message-ID: <336042.rc1728923233@nixpkgs.nixlore.dev>
In-Reply-To: <336042.rc1728916148@nixpkgs.nixlore.dev>
References: <336042@nixpkgs.nixlore.dev> <336042.rc1728916148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336042#discussion_r1728923233
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
> @@ -4,12 +4,8 @@
> [...]
> -rec {
> -  addRtp = drv:
> -    drv // {
> -      rtp = lib.warn "`rtp` attribute is deprecated, use `outPath` instead." drv.outPath;
> -      overrideAttrs = f: addRtp (drv.overrideAttrs f);
> -    };
> +{
> +  addRtp = drv: lib.warn "`addRtp` is deprecated, does nothing." drv;

no one is using addRtp and it breaks overrideAttrs in some ways. It has been deprecated for a few releases now, it's me being nice for the last release and if no one complains about it after next release, remove it completely.
