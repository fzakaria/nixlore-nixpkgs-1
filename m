From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{nano,vim,emacs}: move editor specific `pathsToLink` to their specific module
Date: Sat, 15 Jun 2024 08:16:50 +0000
Message-ID: <319910.rc1640888824@nixpkgs.nixlore.dev>
In-Reply-To: <319910.rc1640865938@nixpkgs.nixlore.dev>
References: <319910@nixpkgs.nixlore.dev> <319910.rc1640865938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319910#discussion_r1640888824
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vim.nix b/nixos/modules/programs/vim.nix
> @@ -21,5 +21,6 @@ in {
>    config = lib.mkIf cfg.defaultEditor {
>      environment.systemPackages = [ cfg.package ];
>      environment.variables = { EDITOR = lib.mkOverride 900 "vim"; };
> +    environment.pathsToLink = [ "/share/vim-plugins" ];

The vim module should probably get a refactor, to have a separated enable option.
