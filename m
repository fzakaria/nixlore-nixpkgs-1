From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add missing dependencies
Date: Tue, 26 Nov 2024 15:01:24 +0000
Message-ID: <359307.rc1858709060@nixpkgs.nixlore.dev>
In-Reply-To: <359307.rc1858701487@nixpkgs.nixlore.dev>
References: <359307@nixpkgs.nixlore.dev> <359307.rc1858701487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359307#discussion_r1858709060
X-GitHub-Login: khaneliman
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

I'm fine with either, I didn't see a concrete opinion on https://github.com/NixOS/nixpkgs/pull/358809#issuecomment-2496254619 so left it in here for now until that one was resolved. If we want to merge that and then just skip checking on these completions, I can do that instead.
