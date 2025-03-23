From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Sun, 23 Mar 2025 08:17:14 +0000
Message-ID: <386513.rc2009044320@nixpkgs.nixlore.dev>
In-Reply-To: <386513.rc1997557110@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.rc1997557110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r2009044320
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -455,7 +455,7 @@ let
>          lib.mapAttrs
>            (
>              name: value:
> -            lib.throwIf (finalAttrs.doInstallCheck && attrs.${name} == [ ])

I didn't notice that when committing [Sandro's suggestion of removing the `finalAttrs.doInstallCheck` condition from the throwing](https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1991352139). Sorry for the confusion.

> My naive understanding is that you just want to throw an error when the user makes a mistake and:
> 
>     * enables the check phase
> 
>     * does not enable any tests

Exactly.

> If that's true, then why remove the install check condition?

The implication behind the choice to consider `finalAttrs.doInstallCheck` in the assertion would be tolerating the existence of `enabledTests = [ ]` in addition to `enabledTests = null`. That would increase the cases to consider in derivation overriding.
