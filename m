From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.idris2-nvim: init at 2023-09-05
Date: Tue, 09 Apr 2024 12:15:37 +0000
Message-ID: <302259.rc1557535808@nixpkgs.nixlore.dev>
In-Reply-To: <302259.rc1557379774@nixpkgs.nixlore.dev>
References: <302259@nixpkgs.nixlore.dev> <302259.rc1557379774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302259#discussion_r1557535808
X-GitHub-Login: mattpolzin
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

Happy to add those lines to the override. I'll sanity check first, but my recollection is that the plugin fails to start without nui; I assume the README is out of date about it being optional. If I find things do start up without nui I'll remove it!
