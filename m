From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.selda-sqlite: unbreak
Date: Wed, 14 May 2025 14:30:53 +0000
Message-ID: <405820.rc2089096029@nixpkgs.nixlore.dev>
In-Reply-To: <405820.patch.6d7682b4a036@nixpkgs.nixlore.dev>
References: <405820@nixpkgs.nixlore.dev> <405820.patch.6d7682b4a036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405820#discussion_r2089096029
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1057,7 +1057,13 @@ self: super:
> [...]
>              # 2025-04-09: jailbreak to allow bytestring >= 0.12, text >= 2.1
> -            jailbreak = true;
> +            # Note: jailbreak can't handle constraints under an if(flag)
> +            postPatch = ''
> +              sed -i ${name}.cabal \
> +                -e 's/\(bytestring\) .*/\1/w c1' \
> +                -e 's/\(text\) .*/\1/w c2'
> +              test -s c1 && test -s c2

That's just gonna have the build fail without any message which will cost whoever is going to debug this some time…
