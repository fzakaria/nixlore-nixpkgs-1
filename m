From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kulala-nvim: init at 2024-09-30
Date: Fri, 13 Sep 2024 04:44:28 +0000
Message-ID: <332758.rc1758171516@nixpkgs.nixlore.dev>
In-Reply-To: <332758.patch.374cfef887ad@nixpkgs.nixlore.dev>
References: <332758@nixpkgs.nixlore.dev> <332758.patch.374cfef887ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332758#discussion_r1758171516
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -911,6 +911,15 @@
>      passthru.python3Dependencies = ps: [ ps.jupytext ];
>    };
>  
> +  kulala-nvim = super.kulala-nvim.overrideAttrs {
> +    dependencies = with self; [ (nvim-treesitter.withPlugins (p: [ p.http ])) ];

As stated in https://github.com/NixOS/nixpkgs/pull/332758#issuecomment-2325251619, it overwrites user configuration. Better would be to do:

```suggestion
    dependencies = with self; [
      nvim-treesitter
      nvim-treesitter-parsers.http
    ];
```
