From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.selda-sqlite: unbreak
Date: Sat, 10 May 2025 12:47:59 +0000
Message-ID: <405820.rc2083136389@nixpkgs.nixlore.dev>
In-Reply-To: <405820.rc2083099510@nixpkgs.nixlore.dev>
References: <405820@nixpkgs.nixlore.dev> <405820.rc2083099510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405820#discussion_r2083136389
X-GitHub-Login: rnhmjoj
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

> I have a weak preference for substituteInPlace --replace-fail since that would let us know when to remove this.

It's not possible with substituteInPlace: this code applies to 3 packages and the whitespace is different in each .cabal file, so you need a regex. However we can make sed fail too.
