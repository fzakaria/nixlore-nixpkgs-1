From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Assorted haskellPackages fixes
Date: Thu, 06 Jun 2024 09:02:57 +0000
Message-ID: <317451.rc1629081520@nixpkgs.nixlore.dev>
In-Reply-To: <317451.patch.4636757b18c6@nixpkgs.nixlore.dev>
References: <317451@nixpkgs.nixlore.dev> <317451.patch.4636757b18c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317451#discussion_r1629081520
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1359,18 +1359,17 @@ self: super: {
> [...]
>          hash = "sha256-FLr1KfBaSYzI6MiZIBY1CkgAb5sThvvgjrSAN8EV0h4=";
>        })
> -      # Fix build with vector >= 0.13
> +      # Fix build with vector >= 0.13, mtl >= 2.3 (https://github.com/redelmann/scat/pull/8)
>        (fetchpatch {
> -        url = "https://github.com/redelmann/scat/commit/e21cc9c17b5b605b5bc0aacad66d44bbe0beb8c4.diff";
> -        hash = "sha256-MifHb2EKZx8skOcs+2t54CzxAS4PaEC0OTEfq4yVXzk=";
> +        url = "https://github.com/redelmann/scat/compare/master..c6a3636548d628f32d8edc73a333188ce24141a7.patch";

Please use the current commit hash of `master` instead of the branch name so the patch can be reproduced in the future.
