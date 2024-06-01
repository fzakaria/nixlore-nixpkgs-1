From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: add alternateEditor option
Date: Sat, 01 Jun 2024 03:15:13 +0000
Message-ID: <316230.rc1623133712@nixpkgs.nixlore.dev>
In-Reply-To: <316230.patch.9a50ec15c5b6@nixpkgs.nixlore.dev>
References: <316230@nixpkgs.nixlore.dev> <316230.patch.9a50ec15c5b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316230#discussion_r1623133712
X-GitHub-Login: jian-lin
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

Here are some issues I notice:
- Always passing `-c` prevents users from re-using existing frame(s).
- An empty string of `cfg.alternativeEditor` starts **another** Emacs daemon which is not managed by systemd.  I think it is a bad idea.  Users of this module probably want their daemon to be managed by systemd.
- The single quote in `-a '...'` causes issues if `cfg.alternativeEditor` contains environment variables.
