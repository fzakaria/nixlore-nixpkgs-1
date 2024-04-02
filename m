From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.competitest-nvim: init at 2024-01-23
Date: Tue, 02 Apr 2024 22:28:13 +0000
Message-ID: <301023.rc1548694670@nixpkgs.nixlore.dev>
In-Reply-To: <301023.patch.3a42086e3b3c@nixpkgs.nixlore.dev>
References: <301023@nixpkgs.nixlore.dev> <301023.patch.3a42086e3b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301023#discussion_r1548694670
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -404,6 +404,10 @@
>      '';
>    };
>  
> +  competitest-nvim = super.competitest-nvim.overrideAttrs {
> +    dependencies = with self; [ nui-nvim ];

`self.nui-nvim` is shorter.

You could also add a `nvimRequireCheckHook` to have a quick & dirty test. Grep this file for examples
