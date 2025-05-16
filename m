From: "ToborWinner" <ToborWinner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/specialisation: escape and restrict specialisation names
Date: Fri, 16 May 2025 20:47:41 +0000
Message-ID: <405393.rc2093660219@nixpkgs.nixlore.dev>
In-Reply-To: <405393.rc2093640873@nixpkgs.nixlore.dev>
References: <405393@nixpkgs.nixlore.dev> <405393.rc2093640873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405393#discussion_r2093660219
X-GitHub-Login: ToborWinner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/specialisation.nix b/nixos/modules/system/activation/specialisation.nix
> @@ -84,10 +86,18 @@ in
> [...]
> +      '';
> +    }) config.specialisation;
> +
>      system.systemBuilderCommands = ''
>        mkdir $out/specialisation
>        ${concatStringsSep "\n" (
> -        mapAttrsToList (name: path: "ln -s ${path} $out/specialisation/${name}") children
> +        mapAttrsToList (name: path: "ln -s ${path} $out/specialisation/${escapeShellArg name}") children

As far as I know that's what `escapeShellArg` does. For example:
```
nix-repl> lib.escapeShellArg "hi there this is a 'quoted thing'"
"'hi there this is a '\\''quoted thing'\\'''"
```
I think it adds single quotes around the text and escapes any single quotes present in the text itself.
Or did I misunderstand your suggestion?
