From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-parsers.ocamllex: fix build on darwin
Date: Tue, 08 Apr 2025 14:57:36 +0000
Message-ID: <397010.rc2033393129@nixpkgs.nixlore.dev>
In-Reply-To: <397010.patch.99a517284208@nixpkgs.nixlore.dev>
References: <397010@nixpkgs.nixlore.dev> <397010.patch.99a517284208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397010#discussion_r2033393129
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -13,10 +14,27 @@ self: super:
> [...]
> +        (prev.ocamllex.overrideAttrs {
> +          src = prev.ocamllex.src.override {
> +            hash = "sha256-UBGVc98lrtTCp/kYDEFM/8iG9n7Tekx+xbE7Wdyp2uQ=";
> +          };
> +        })
> +      else
> +        prev.ocamllex;
>    };

Feels like a maintenance nightmare.. Can we add a TODO: to remove after https://github.com/314eter/tree-sitter-ocamllex/issues/10 is resolved. Is this observable on hydra ? Or is it just when users try to build natively before it's cached from hydra?
