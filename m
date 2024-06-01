From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: add alternateEditor option
Date: Sat, 01 Jun 2024 09:08:36 +0000
Message-ID: <316230.rc1623185609@nixpkgs.nixlore.dev>
In-Reply-To: <316230.patch.9a50ec15c5b6@nixpkgs.nixlore.dev>
References: <316230@nixpkgs.nixlore.dev> <316230.patch.9a50ec15c5b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316230#discussion_r1623185609
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
> @@ -85,7 +99,10 @@ in
>  
>      environment.systemPackages = [ cfg.package editorScript ];
>  
> -    environment.variables.EDITOR = mkIf cfg.defaultEditor (mkOverride 900 "emacseditor");
> +    environment.variables = {
> +      EDITOR = mkIf cfg.defaultEditor (mkOverride 900 "emacseditor");
> +      ALTERNATE_EDITOR = cfg.alternateEditor;

There is an issue of using an environment variable `ALTERNATE_EDITOR` instead of setting `--alternate-editor` in the script.  If a user changes`alternateEditor` and runs `nixos-rebuild test (or switch)`, `ALTERNATE_EDITOR` is not updated in the current shell.
