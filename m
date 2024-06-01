From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: add alternateEditor option
Date: Sat, 01 Jun 2024 07:03:23 +0000
Message-ID: <316230.rc1623165757@nixpkgs.nixlore.dev>
In-Reply-To: <316230.rc1623133712@nixpkgs.nixlore.dev>
References: <316230@nixpkgs.nixlore.dev> <316230.rc1623133712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316230#discussion_r1623165757
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
> @@ -83,9 +84,9 @@ in
>        wantedBy = if cfg.startWithGraphical then [ "graphical-session.target" ] else [ "default.target" ];
>      };
>  
> -    environment.systemPackages = [ cfg.package editorScript ];
> +    environment.systemPackages = [ cfg.package ];
>  
> -    environment.variables.EDITOR = mkIf cfg.defaultEditor (mkOverride 900 "emacseditor");
> +    environment.variables.EDITOR = mkIf cfg.defaultEditor (mkOverride 900 "emacsclient -ca '${cfg.alternativeEditor}'");

2. Fair enough, I'll set the default altEditor value back to "emacs"
