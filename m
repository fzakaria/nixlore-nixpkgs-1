From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: pkgs.formats version of lib.generators.toINIWithGlobalSection
Date: Mon, 05 Feb 2024 10:39:31 +0000
Message-ID: <286399.rc1477982209@nixpkgs.nixlore.dev>
In-Reply-To: <286399.patch.8b2d86b982c5@nixpkgs.nixlore.dev>
References: <286399@nixpkgs.nixlore.dev> <286399.patch.8b2d86b982c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286399#discussion_r1477982209
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -142,6 +142,63 @@ rec {
> [...]
> +    # Represents lists as duplicate keys
> +    listsAsDuplicateKeys ? false,
> +    # Alternative to listsAsDuplicateKeys, converts list to non-list
> +    # listToValue :: [IniAtom] -> IniAtom
> +    listToValue ? null,
> +    ...
> +    }@args:
> +    assert !listsAsDuplicateKeys || listToValue == null;

IMO slightly easier to read with an implication:

```suggestion
    assert listsAsDuplicateKeys -> listToValue == null;
```
