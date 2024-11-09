From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neoconf-nvim: add dependencies
Date: Sat, 09 Nov 2024 09:37:17 +0000
Message-ID: <354673.rc1835328241@nixpkgs.nixlore.dev>
In-Reply-To: <354673.patch.c4f452f621f6@nixpkgs.nixlore.dev>
References: <354673@nixpkgs.nixlore.dev> <354673.patch.c4f452f621f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354673#discussion_r1835328241
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1532,6 +1532,10 @@ in
>      dependencies = with self; [ ultisnips ];
>    };
>  
> +  neoconf-nvim = super.neoconf-nvim.overrideAttrs {
> +    dependencies = with self; [ nvim-lspconfig ];

It's a good practice to also add a smoke test

```suggestion
    dependencies = with self; [ nvim-lspconfig ];

    doInstallCheck = true;
    nvimRequireCheck = "neoconf";
```
