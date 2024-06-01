From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: add alternateEditor option
Date: Sat, 01 Jun 2024 09:16:32 +0000
Message-ID: <316230.rc1623186518@nixpkgs.nixlore.dev>
In-Reply-To: <316230.rc1623185609@nixpkgs.nixlore.dev>
References: <316230@nixpkgs.nixlore.dev> <316230.rc1623185609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316230#discussion_r1623186518
X-GitHub-Login: acid-bong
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

Welp, that's an issue with all envvars, no? I would imagine an Emacs user rather test the alteditor with `emacsclient -a "new value"` or, at worst, with `ALTERNATE_EDITOR="new value" emacsclient`.

(this assumes that a user did read the option's description)
