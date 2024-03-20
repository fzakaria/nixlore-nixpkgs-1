From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Wed, 20 Mar 2024 00:24:43 +0000
Message-ID: <293498.rc1531306156@nixpkgs.nixlore.dev>
In-Reply-To: <293498.rc1531279908@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.rc1531279908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r1531306156
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/bartender/default.nix b/pkgs/os-specific/darwin/bartender/default.nix
> @@ -1,48 +1,31 @@
> [...]
> -, stdenvNoCC
>  , fetchurl
> -, _7zz
> +, darwin
>  }:
>  
> -stdenvNoCC.mkDerivation (finalAttrs: {
> +darwin.installBinaryPackage rec {

Based on my understanding, [`mkDerivation`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L46) takes either an attrset or a function (the `finalAttrs` pattern) as argument.

This PR introduces `installBinaryPackage` to simplify the process of packaging macOS apps and reduces the overuse of `mkDerivation` (code duplication in general). It takes an attrset as argument, i.e. the `finalAttrs` pattern is not applicable here.
