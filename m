From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.selda-sqlite: unbreak
Date: Sat, 10 May 2025 10:24:05 +0000
Message-ID: <405820.rc2083100515@nixpkgs.nixlore.dev>
In-Reply-To: <405820.rc2083099510@nixpkgs.nixlore.dev>
References: <405820@nixpkgs.nixlore.dev> <405820.rc2083099510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405820#discussion_r2083100515
X-GitHub-Login: wolfgangwalther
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

> FTR, we intentionally leave conditionals alone [NixOS/jailbreak-cabal@99eac40](https://github.com/NixOS/jailbreak-cabal/commit/99eac40deb481b185fd93fd307625369ff5e1ec0).

I'm not sure I'm buying the argument made in that commit. The constraints under the flag are required to pick the correct version for a solver - and then to add another peer dependency at the same time for this case.

But none of that applies to us in nixpkgs. The versions we provide are set. The flag configuration is as well. When you hit a constraint and want to jailbreak it, it doesn't matter for us whether it's behind a flag or not.

What am I missing?

Edit: Maybe I am missing some kind of reverse mechanism that sets the flags based on the provided dependencies? I guess I just don't know about this feature.
