From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.copilot-lualine: init at 2024-09-03
Date: Thu, 03 Oct 2024 21:57:01 +0000
Message-ID: <344278.rc1786885819@nixpkgs.nixlore.dev>
In-Reply-To: <344278.patch.2857bad89841@nixpkgs.nixlore.dev>
References: <344278@nixpkgs.nixlore.dev> <344278.patch.2857bad89841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344278#discussion_r1786885819
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -561,6 +561,10 @@ in
>      dependencies = with self; [ copilot-lua plenary-nvim ];
>    };
>  
> +  copilot-lualine = super.copilot-lualine.overrideAttrs {
> +    dependencies = with self; [ copilot-lua lualine-nvim ];
> +  };
> +

Can we try to throw a
```
doInstallCheck ) true;
nvimRequireCheck = "copilot-lua";
```
here ?
