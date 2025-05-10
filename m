From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.selda-sqlite: unbreak
Date: Sat, 10 May 2025 10:19:48 +0000
Message-ID: <405820.rc2083099510@nixpkgs.nixlore.dev>
In-Reply-To: <405820.patch.6d7682b4a036@nixpkgs.nixlore.dev>
References: <405820@nixpkgs.nixlore.dev> <405820.patch.6d7682b4a036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405820#discussion_r2083099510
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1057,7 +1057,12 @@ self: super:
>                }
>                + "/${name}";
>              # 2025-04-09: jailbreak to allow bytestring >= 0.12, text >= 2.1
> -            jailbreak = true;
> +            # Note: jailbreak can't handle constraints under an if(flag)
> +            postPatch = ''
> +              sed -i ${name}.cabal \

I have a weak preference for `substituteInPlace --replace-fail` since that would let us know when to remove this.

FTR, we intentionally leave conditionals alone https://github.com/NixOS/jailbreak-cabal/commit/99eac40deb481b185fd93fd307625369ff5e1ec0.
