From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/vim:_add_enable_option_and_link_`/share/v?= =?utf-8?q?im-plugins`_only_when_=E2=80=A6?=
Date: Thu, 11 Jul 2024 06:11:42 +0000
Message-ID: <326162.rc1673457319@nixpkgs.nixlore.dev>
In-Reply-To: <326162.rc1673383953@nixpkgs.nixlore.dev>
References: <326162@nixpkgs.nixlore.dev> <326162.rc1673383953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326162#discussion_r1673457319
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vim.nix b/nixos/modules/programs/vim.nix
> @@ -4,22 +4,20 @@ let
> [...]
>        example = "vim-full";
>      };
>    };
>  
> -  config = lib.mkIf cfg.defaultEditor {
> -    environment.systemPackages = [ cfg.package ];
> -    environment.variables = { EDITOR = lib.mkOverride 900 "vim"; };
> +  config = lib.mkIf cfg.enable {

> Switched over to using `config.warnings` as `lib.warnIf`gave an infinity recursive error.

You're right, I forgot how to do this.
