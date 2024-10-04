From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.ini: disable merging as list by default
Date: Fri, 04 Oct 2024 15:12:06 +0000
Message-ID: <346299.rc1787867617@nixpkgs.nixlore.dev>
In-Reply-To: <346299.patch.e14483d6a673@nixpkgs.nixlore.dev>
References: <346299@nixpkgs.nixlore.dev> <346299.patch.e14483d6a673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346299#discussion_r1787867617
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -109,18 +109,21 @@ rec {
>        singleIniAtom = nullOr (oneOf [ bool int float str ]) // {
>          description = "INI atom (null, bool, int, float or string)";
>        };
> -      iniAtom = { listsAsDuplicateKeys, listToValue }:
> +      iniAtom = { listsAsDuplicateKeys, listToValue, mergeAsList }:
> +        let
> +          wrapper = if mergeAsList then coercedTo singleIniAtom lib.singleton else either singleIniAtom;

I think renaming `wrapper` → `singleIniAtomOr` would make it a bit clearer what this wrapper function does, although it kind of obscures that it may also do coercion.
