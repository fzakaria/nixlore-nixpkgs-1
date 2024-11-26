From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add missing dependencies
Date: Tue, 26 Nov 2024 14:57:55 +0000
Message-ID: <359307.rc1858701487@nixpkgs.nixlore.dev>
In-Reply-To: <359307.patch.567a36cf623e@nixpkgs.nixlore.dev>
References: <359307@nixpkgs.nixlore.dev> <359307.patch.567a36cf623e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359307#discussion_r1858701487
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -537,6 +540,10 @@ in
>      nvimRequireCheck = "cmp_tmux";
>    };
>  
> +  cmp-vimtex = super.cmp-vimtex.overrideAttrs {
> +    dependencies = [ self.nvim-cmp ];

I thought we wanted to avoid that, as it can be used by blink.cmp too ?
