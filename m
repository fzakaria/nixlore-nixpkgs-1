From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.selda-sqlite: unbreak
Date: Wed, 14 May 2025 17:47:39 +0000
Message-ID: <405820.rc2089446607@nixpkgs.nixlore.dev>
In-Reply-To: <405820.rc2083099510@nixpkgs.nixlore.dev>
References: <405820@nixpkgs.nixlore.dev> <405820.rc2083099510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405820#discussion_r2089446607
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

So, I guess 3x replace-fail would be easiest to maintain for us (?)
