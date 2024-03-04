From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Implement runtime-substitution JSON format
Date: Mon, 04 Mar 2024 09:55:30 +0000
Message-ID: <293034.rc1510895826@nixpkgs.nixlore.dev>
In-Reply-To: <293034.rc1510879389@nixpkgs.nixlore.dev>
References: <293034@nixpkgs.nixlore.dev> <293034.rc1510879389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293034#discussion_r1510895826
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -69,6 +69,51 @@ rec {
> [...]
> +                [{attrpath = []; source = value._runtimeSource;}]
> +            else
> +              lib.concatLists (lib.mapAttrsToList (name: value: map (prefixSubstitution name) (findSubstitutions value)) value)
> +          else
> +            throw "unexpected type for jsonWithRuntimeSubstitution. How did you get this past module type checking??"
> +    ;
> +
> +    generate = filename: value: let

I'm afraid I'm not sure what you mean with that: the variables inside jq are generated with `imap0` (i.e. `file0`, `file1`, etc.) pointing to the files where the secrets are.
This was done on purpose to avoid having to build fancy, error-prone serialisation logic in case the filename as special chars that cannot be used for variable names.
