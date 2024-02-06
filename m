From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: pkgs.formats version of lib.generators.toINIWithGlobalSection
Date: Tue, 06 Feb 2024 13:43:56 +0000
Message-ID: <286399.rc1479820632@nixpkgs.nixlore.dev>
In-Reply-To: <286399.rc1477982209@nixpkgs.nixlore.dev>
References: <286399@nixpkgs.nixlore.dev> <286399.rc1477982209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286399#discussion_r1479820632
X-GitHub-Login: benaryorg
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

Agreed. I just copy&pasted that part of the code, so I didn't give it any second thought. I changed it throughout the file now.
