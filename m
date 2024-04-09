From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.idris2-nvim: init at 2023-09-05
Date: Tue, 09 Apr 2024 10:12:12 +0000
Message-ID: <302259.rc1557379774@nixpkgs.nixlore.dev>
In-Reply-To: <302259.patch.e3d5ff883248@nixpkgs.nixlore.dev>
References: <302259@nixpkgs.nixlore.dev> <302259.patch.e3d5ff883248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302259#discussion_r1557379774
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

could you add 
```
    doInstallCheck = true;
    nvimRequireCheck = "idris2";
```
to check we are not missing anything ? also nui-nvim is said to be optional so I would probably remove it
