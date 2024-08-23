From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enable structuredAttrs for vimPlugins
Date: Fri, 23 Aug 2024 12:47:49 +0000
Message-ID: <336042.rc1728916148@nixpkgs.nixlore.dev>
In-Reply-To: <336042.patch.e9f4eb9728aa@nixpkgs.nixlore.dev>
References: <336042@nixpkgs.nixlore.dev> <336042.patch.e9f4eb9728aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336042#discussion_r1728916148
X-GitHub-Login: SuperSandro2000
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

Why not keep the migration help?
