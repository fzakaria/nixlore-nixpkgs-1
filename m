From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.ini: disable merging as list by default
Date: Fri, 04 Oct 2024 15:08:02 +0000
Message-ID: <346299.rc1787862247@nixpkgs.nixlore.dev>
In-Reply-To: <346299.patch.e14483d6a673@nixpkgs.nixlore.dev>
References: <346299@nixpkgs.nixlore.dev> <346299.patch.e14483d6a673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346299#discussion_r1787862247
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

I think something like `atomsCoercedToLists` would be a better name since this this won't just affect merging.

With this change, options queried through the `config` param will now return atoms instead of lists for non-list settings.
