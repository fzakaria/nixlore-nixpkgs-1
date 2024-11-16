From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.beam-postgres: fix build
Date: Sat, 16 Nov 2024 06:03:03 +0000
Message-ID: <356378.rc1844917762@nixpkgs.nixlore.dev>
In-Reply-To: <356378.patch.ec31910fe727@nixpkgs.nixlore.dev>
References: <356378@nixpkgs.nixlore.dev> <356378.patch.ec31910fe727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356378#discussion_r1844917762
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3062,4 +3062,9 @@ self: super: {
>       '';
>    }) super.quickcheck-state-machine;
>  
> +  testcontainers = lib.pipe super.testcontainers [
> +    dontCheck   # Tests require docker
> +    doJailbreak # https://github.com/testcontainers/testcontainers-hs/pull/58

Got the line endings error when trying to apply the patch
