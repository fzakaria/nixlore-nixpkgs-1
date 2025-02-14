From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: clean up broken packages' configuration
Date: Fri, 14 Feb 2025 00:09:57 +0000
Message-ID: <381864.rc1955374592@nixpkgs.nixlore.dev>
In-Reply-To: <381864.patch.cf1abf5e0a13@nixpkgs.nixlore.dev>
References: <381864@nixpkgs.nixlore.dev> <381864.patch.cf1abf5e0a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381864#discussion_r1955374592
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
> @@ -744,12 +744,6 @@ broken-packages:
> [...]
>    - chalmers-lava2000 # failure in job https://hydra.nixos.org/build/233239592 at 2023-09-02
> -  - changelog-d # failure in job https://hydra.nixos.org/build/252716175 at 2024-03-16
> -  - changelog-d # failure in job https://hydra.nixos.org/build/253689337 at 2024-03-31
> -  - changelog-d # failure in job https://hydra.nixos.org/build/255671571 at 2024-04-16
> -  - changelog-d # failure in job https://hydra.nixos.org/build/257082502 at 2024-04-27
> -  - changelog-d # failure in job https://hydra.nixos.org/build/259607598 at 2024-05-15
> -  - changelog-d # failure in job https://hydra.nixos.org/build/259957724 at 2024-05-19
>    - changelog-d # failure in job https://hydra.nixos.org/build/260724402 at 2024-05-25

You can remove this altogether. changelog-d is a package that is not defined in `hackage-packages.nix`, so these entries get generated erroneously (we should probably attempt to fix this).
