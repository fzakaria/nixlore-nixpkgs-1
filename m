From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6: use makeScopeWithSplicing
Date: Wed, 20 Dec 2023 15:46:26 +0000
Message-ID: <265524.rc1432884322@nixpkgs.nixlore.dev>
In-Reply-To: <265524.rc1431799785@nixpkgs.nixlore.dev>
References: <265524@nixpkgs.nixlore.dev> <265524.rc1431799785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265524#discussion_r1432884322
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -163,26 +169,32 @@ let
> [...]
>            substitutions = {
>              inherit debug;
>              fix_qmake_libtool = ./hooks/fix-qmake-libtool.sh;
>            };
> -        } ./hooks/qmake-hook.sh;
> +        } ./hooks/qmake-hook.sh) { };
> +    } // lib.optionalAttrs config.allowAliases {
> +      # Convert to a throw on 03-01-2023 and backport the change.

Meant 2024 :P

I have it in my calendar so no need to fix the typo
