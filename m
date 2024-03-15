From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Implement runtime-substitution JSON format
Date: Fri, 15 Mar 2024 13:51:10 +0000
Message-ID: <293034.rc1526320702@nixpkgs.nixlore.dev>
In-Reply-To: <293034.rc1510879389@nixpkgs.nixlore.dev>
References: <293034@nixpkgs.nixlore.dev> <293034.rc1510879389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293034#discussion_r1526320702
X-GitHub-Login: lheckemann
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

The former would be a bug in this code, and the latter will cause the substitution script to fail.
