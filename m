From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.ghcjs: fix unevaluatable packages
Date: Tue, 02 Jan 2024 09:41:14 +0000
Message-ID: <278224.rc1439284087@nixpkgs.nixlore.dev>
In-Reply-To: <278224.patch.64a101d284be@nixpkgs.nixlore.dev>
References: <278224@nixpkgs.nixlore.dev> <278224.patch.64a101d284be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278224#discussion_r1439284087
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
> @@ -26,7 +28,6 @@ self: super:
>  
>    # GHCJS does not ship with the same core packages as GHC.
>    # https://github.com/ghcjs/ghcjs/issues/676
> -  stm = doJailbreak self.stm_2_5_1_0;

This instead needs to be changed to `stm_2_5_3_0`. ghcjs doesn't ship `stm` as a core package, so this would break other packages that depend on it.
