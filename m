From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.remote-nvim-nvim: init at 2024-08-04
Date: Sun, 01 Dec 2024 03:19:08 +0000
Message-ID: <360621.rc1864717579@nixpkgs.nixlore.dev>
In-Reply-To: <360621.patch.e80fe3299c78@nixpkgs.nixlore.dev>
References: <360621@nixpkgs.nixlore.dev> <360621.patch.e80fe3299c78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360621#discussion_r1864717579
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2234,6 +2234,14 @@ in
> [...]
>    };
>  
> +  remote-nvim-nvim = super.remote-nvim-nvim.overrideAttrs {
> +    dependencies = with self; [
> +      nui-nvim
> +      plenary-nvim
> +    ];
> +    nvimSkipModule = "repro";

It shouldn't be `repro`, but `remote-nvim`...

https://github.com/amitds1997/remote-nvim.nvim/blob/main/repro.lua
