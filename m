From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Implement runtime-substitution JSON format
Date: Tue, 05 Mar 2024 12:07:12 +0000
Message-ID: <293034.rc1512712204@nixpkgs.nixlore.dev>
In-Reply-To: <293034.rc1510879389@nixpkgs.nixlore.dev>
References: <293034@nixpkgs.nixlore.dev> <293034.rc1510879389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293034#discussion_r1512712204
X-GitHub-Login: SuperSandro2000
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

What happens when I reference a secret for which no mapping to a file exists? Or the oath to the file doesn't exist?
