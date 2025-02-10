From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mas: 1.8.6 -> 1.9.0
Date: Mon, 10 Feb 2025 23:15:06 +0000
Message-ID: <379858.rc1950029901@nixpkgs.nixlore.dev>
In-Reply-To: <379858.rc1948258570@nixpkgs.nixlore.dev>
References: <379858@nixpkgs.nixlore.dev> <379858.rc1948258570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379858#discussion_r1950029901
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
> @@ -1,28 +1,27 @@
> [...]
> -  fetchurl,
> -  installShellFiles,
> -  testers,
> -  mas,
> -}:
> +{ lib, stdenvNoCC, fetchurl, libarchive, p7zip, testers, mas, }:
>  
>  stdenvNoCC.mkDerivation rec {

@ethancedwards8 Since you thumbsed my comment down I would like to encourage you to look at [the contributor guidelines for reviewing PRs](https://github.com/NixOS/nixpkgs/blob/7fd3a72d52b512aa8515c4d384a185bac5e06d6c/CONTRIBUTING.md#how-to-review-pull-requests) and the relevant discussions in https://github.com/NixOS/nixpkgs/pull/370949 and https://github.com/NixOS/nixpkgs/pull/264651. Nitpicking unrelated lines in files touched by PRs that don’t introduce new instances of problematic patterns, are orthogonal to the subject of the nitpick, and don’t already do any other substantive refactoring is generally inappropriate, as it discourages contributors and promotes a culture of bikeshedding and nitpicking over substantive review. This applies especially in the case of something like `finalAttrs` which is not always unambiguously superior to the alternatives. Automated linting and treewides are better avenues for this kind of thing.
