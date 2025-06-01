From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.uv-nvim: init at 2025-05-31
Date: Sun, 01 Jun 2025 14:11:47 +0000
Message-ID: <412945.rc2119182209@nixpkgs.nixlore.dev>
In-Reply-To: <412945.rc2119178857@nixpkgs.nixlore.dev>
References: <412945@nixpkgs.nixlore.dev> <412945.rc2119178857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412945#discussion_r2119182209
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3528,6 +3528,12 @@ in
>      postPatch = "cd editor-support/vim";
>    };
>  
> +  uv-vim = super.uv-vim.overrideAttrs{
> +    dependencies = with self; [
> +      telescope-nvim
> +    ];

Don't forget to add `uv` to the start of the file, if it is not already there
