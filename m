From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/top-level: make package sets composable (platform override approach)
Date: Sat, 08 Feb 2025 15:33:10 +0000
Message-ID: <380342.c2645788722@nixpkgs.nixlore.dev>
In-Reply-To: <380342@nixpkgs.nixlore.dev>
References: <380342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342#issuecomment-2645788722
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested `nix-build nixos/release-small.nix -A nixos.tests.containers-imperative`, which lead to the [first revert](https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2614240177). Builds fine.

I also built `userborn.tests` successfully, which was the first failure mentioned after the reapply: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2629547165. The fix for the test has been [reverted](https://github.com/NixOS/nixpkgs/pull/379802) in the meantime, so we are starting from a clean slate here.

@PedroHLC since you mimicked the `top-level/stage.nix` code in https://github.com/chaotic-cx/nyx/blob/894d1db77131a4a449d1993c7ba314ee15dd4e36/shared/make-microarch.nix#L23-L31, you might want to have a look at af0075c13aa0d7d3e2c60bf80abd6afe9dbc1a00. Although, I think you might not even need any adjustments there. You will need to adjust to #380005, though - which is something you can already do with `lib.systems.equals`.

It would be good to double check that this PR works fine for nix-darwin and nixvim (although there is no reason at all to believe it shouldn't). @MattSturgeon can you confirm?
