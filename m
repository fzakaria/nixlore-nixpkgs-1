From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.idris2-nvim: init at 2023-09-05
Date: Tue, 09 Apr 2024 12:37:50 +0000
Message-ID: <302259.rc1557563011@nixpkgs.nixlore.dev>
In-Reply-To: <302259.rc1557379774@nixpkgs.nixlore.dev>
References: <302259@nixpkgs.nixlore.dev> <302259.rc1557379774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302259#discussion_r1557563011
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -723,6 +723,10 @@
>      src = "${hurl.src}/contrib/vim";
>    };
>  
> +  idris2-nvim = super.idris2-nvim.overrideAttrs {
> +    dependencies = with self; [ nui-nvim nvim-lspconfig ];
> +  };

hehe that's why I asked. My goal is to run more and more upstream tests for neovim plugins. 
In absence of those or as a quick hack, the `nvimRequireCheck` is hepful  and already  helped find missing depenencies like that.
