From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{nano,vim,emacs}: move editor specific `pathsToLink` to their specific module
Date: Sat, 15 Jun 2024 07:59:23 +0000
Message-ID: <319910.rc1640874925@nixpkgs.nixlore.dev>
In-Reply-To: <319910.patch.79cac8470a6c@nixpkgs.nixlore.dev>
References: <319910@nixpkgs.nixlore.dev> <319910.patch.79cac8470a6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319910#discussion_r1640874925
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
> @@ -85,6 +85,8 @@ in
>      environment.systemPackages = [ cfg.package editorScript ];
>  
>      environment.variables.EDITOR = mkIf cfg.defaultEditor (mkOverride 900 "emacseditor");
> +
> +    environment.pathsToLink = [ "/share/emacs" ];

For Emacs, this is wrong.  This module is not `programs.emacs`, it is `services.emacs` which is used to config an Emacs daemon.  Not all Emacs users want to use the `services.emacs` module.
