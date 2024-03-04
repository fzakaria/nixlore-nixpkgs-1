From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Implement runtime-substitution JSON format
Date: Mon, 04 Mar 2024 09:43:32 +0000
Message-ID: <293034.rc1510879389@nixpkgs.nixlore.dev>
In-Reply-To: <293034.patch.1c8d9bf860d8@nixpkgs.nixlore.dev>
References: <293034@nixpkgs.nixlore.dev> <293034.patch.1c8d9bf860d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293034#discussion_r1510879389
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

I don't see how this would properly handle typos in the variable names but it could also be that I just didn't spot it because the code is a bit to complex for me.
