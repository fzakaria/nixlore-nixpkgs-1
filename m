From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{nano,vim,emacs}: move editor specific `pathsToLink` to their specific module
Date: Sat, 15 Jun 2024 08:19:44 +0000
Message-ID: <319910.rc1640891814@nixpkgs.nixlore.dev>
In-Reply-To: <319910.rc1640874925@nixpkgs.nixlore.dev>
References: <319910@nixpkgs.nixlore.dev> <319910.rc1640874925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319910#discussion_r1640891814
X-GitHub-Login: jopejoe1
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

Did not realize that, that was only a service for emacs and not emacs itself.
