From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.remote-sshfs-nvim: init at 2024-08-29
Date: Sat, 16 Nov 2024 21:02:22 +0000
Message-ID: <348018.rc1845238841@nixpkgs.nixlore.dev>
In-Reply-To: <348018.patch.c9cb1d918a4a@nixpkgs.nixlore.dev>
References: <348018@nixpkgs.nixlore.dev> <348018.patch.c9cb1d918a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348018#discussion_r1845238841
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1812,6 +1812,14 @@ in
>      nvimRequireCheck = "refactoring";
>    };
>  
> +  remote-sshfs-nvim = super.remote-sshfs-nvim.overrideAttrs {
> +    dependencies = with self; [
> +      telescope-nvim
> +      plenary-nvim
> +    ];

This plugin depends on sshfs and ssh, it is probably a good idea to patch it like here:
https://github.com/NixOS/nixpkgs/blob/3745f505bd20f65c2d71c345c919ef0fb83e1201/pkgs/applications/editors/vim/plugins/overrides.nix#L1489-L1495
