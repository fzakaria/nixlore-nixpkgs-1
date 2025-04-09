From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] haskellPackages: fix some builds
Date: Wed, 09 Apr 2025 22:23:16 +0000
Message-ID: <397451.rc2036216391@nixpkgs.nixlore.dev>
In-Reply-To: <397451.rc2036066488@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev> <397451.rc2036066488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451#discussion_r2036216391
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2969,6 +2969,9 @@ self: super:
>      }))
>  
>    ];
> +
> +  # jailbreak to allow hedgehog >= 1.5

Fair!

The problem with allow-newer is:

1. technically we currently have no way to do this without also doing allow-older. jailbreak is a blunt hammer. I have been procrastinating finishing https://github.com/haskell/cabal/pull/9016 for years at this point.
2. it is just wrong … sometimes library authors really keep upper bounds on purpose. Libs can have breaking changes without breaking compilation. There have been rare cases of jailbreaks introducing runtime bugs in peoples production. Sometimes when we open an issue at upstream about a bound we get the feedback that it can’t be raised, which is another strong reason to actually open those issues. I totally understand the appeal and maybe this is hypocritical because we are never actually this thorough when we manually jailbreak, but this is and has been the reason until now.
