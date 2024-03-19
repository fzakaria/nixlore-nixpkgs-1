From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.fused-effects: jailbreak + unbreak dependents
Date: Tue, 19 Mar 2024 17:38:41 +0000
Message-ID: <297228.rc1530820659@nixpkgs.nixlore.dev>
In-Reply-To: <297228.patch.561eefecdbbf@nixpkgs.nixlore.dev>
References: <297228@nixpkgs.nixlore.dev> <297228.patch.561eefecdbbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297228#discussion_r1530820659
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -204,6 +204,8 @@ self: super: {
>    # Too strict bounds on optparse-applicative
>    weeder = lib.warnIf (lib.versionAtLeast super.weeder.version "2.8.0") "jailbreak on weeder may be obsolete" doJailbreak super.weeder;
>  
> +  fused-effects = doJailbreak (markUnbroken super.fused-effects);

`markUnbroken` is a function of last ressort. Please drop fused-effects from the `broken.yaml` and regenerate hackage-packages.nix.
