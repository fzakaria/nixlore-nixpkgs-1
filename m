From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add missing dependencies
Date: Tue, 26 Nov 2024 16:34:35 +0000
Message-ID: <359307.rc1858871233@nixpkgs.nixlore.dev>
In-Reply-To: <359307.rc1858869388@nixpkgs.nixlore.dev>
References: <359307@nixpkgs.nixlore.dev> <359307.rc1858869388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359307#discussion_r1858871233
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1042,8 +1073,11 @@ in
> [...]
> +  guard-collection = super.guard-nvim.overrideAttrs {
> +    dependencies = with self; [ guard-nvim ];
> +  };
> +
>    guard-nvim = super.guard-nvim.overrideAttrs {
> -    dependencies = with self; [ guard-collection ];
>      nvimRequireCheck = "guard";
>    };

> -- Builtin configuration, optional

`guard-collection` actually depends on `guard-nvim`. It can't be in both places otherwise you get a circular dependency. 

We only want hard required dependencies being forced in and optional need to be provided by consumers downstream.
