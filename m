From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freebsd: fix clang 19 build and improve overridability again
Date: Sat, 30 Nov 2024 07:09:26 +0000
Message-ID: <360313.rc1864140750@nixpkgs.nixlore.dev>
In-Reply-To: <360313.patch.6bf41de4b5be@nixpkgs.nixlore.dev>
References: <360313@nixpkgs.nixlore.dev> <360313.patch.6bf41de4b5be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360313#discussion_r1864140750
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
> @@ -115,7 +116,8 @@ mkDerivation {
>  
>        # idk bro
>        "sys/sys/kbio.h"
> -    ];
> +    ]
> +    ++ extraSrc;

I don't really like this `extraSrc` paradigm. Unfortunately `overrideAttrs` is passed through to the derivation so there's nothing to do what you want.

You could write your own `makeOverridable` which had a different name for its `overrideAttrs` but that sounds like it would be even worse.
