From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.libssh2: unbreak
Date: Fri, 11 Jul 2025 22:19:15 +0000
Message-ID: <424042.rc2201976632@nixpkgs.nixlore.dev>
In-Reply-To: <424042.patch.d88cba942be7@nixpkgs.nixlore.dev>
References: <424042@nixpkgs.nixlore.dev> <424042.patch.d88cba942be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424042#discussion_r2201976632
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3266,6 +3266,18 @@ with haskellLib;
>    # and therefore aren't uploaded to hackage
>    # Needs to be fixed upstream
>    haskore = dontCheck (doJailbreak super.haskore);
> +
> +  # 2025-07-10: Hackage release is outdated, https://github.com/portnov/libssh2-hs/issues/77
> +  libssh2 = overrideCabal (drv: {

Use `overrideSrc` and be sure to set an updated version.

Overall it is preferrable not to have these packages pinned to random revisions. Patches if possible are better (or leaving it broken depending on the case…).
