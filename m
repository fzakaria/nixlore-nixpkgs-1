From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-parsers.ocamllex: fix build on darwin
Date: Tue, 08 Apr 2025 17:12:10 +0000
Message-ID: <397010.rc2033680670@nixpkgs.nixlore.dev>
In-Reply-To: <397010.rc2033393129@nixpkgs.nixlore.dev>
References: <397010@nixpkgs.nixlore.dev> <397010.rc2033393129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397010#discussion_r2033680670
X-GitHub-Login: PerchunPak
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

> Feels like a maintenance nightmare..

Yes, it is unfortunately

> after https://github.com/314eter/tree-sitter-ocamllex/issues/10 is resolved

I suspect the grammar is not actively maintained

> Is this observable on hydra? Or is it just when users try to build natively before it's cached from hydra?

I don't know how to filter builds by package on hydra, except for this:
```
perchun@darwin01 ~/nixpkgs (master)> nix-build -A vimPlugins.nvim-treesitter-parsers.ocamllex.origGrammar.src
this path will be fetched (0.04 MiB download, 0.20 MiB unpacked):
  /nix/store/fbrpa3pg2c4ricpzw8nc50zwrc0wf3hr-source
copying path '/nix/store/fbrpa3pg2c4ricpzw8nc50zwrc0wf3hr-source' from 'https://nix-community.cachix.org'...
/nix/store/fbrpa3pg2c4ricpzw8nc50zwrc0wf3hr-source
```
