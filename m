From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.selda-sqlite: unbreak
Date: Sat, 10 May 2025 10:29:04 +0000
Message-ID: <405820.rc2083102694@nixpkgs.nixlore.dev>
In-Reply-To: <405820.rc2083099510@nixpkgs.nixlore.dev>
References: <405820@nixpkgs.nixlore.dev> <405820.rc2083099510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405820#discussion_r2083102694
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

A flag conditional may, besides restricting the version ranges, set any number of things including e.g. compilation flags. If the flag is marked as automatic, Cabal will attempt to automatically set it based on the preinstalled (by us) versions of packages. If we remove those constraints, it just has to go with the default value of the flag, which may mean incorrect settings and the build failing incorrectly, e.g. because a CPP var isn't set.
