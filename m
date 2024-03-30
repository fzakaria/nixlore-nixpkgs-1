From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: split router into a separate file and remove `with lib;` antipattern
Date: Sat, 30 Mar 2024 20:18:05 +0000
Message-ID: <296500.rc1545491273@nixpkgs.nixlore.dev>
In-Reply-To: <296500.rc1543879631@nixpkgs.nixlore.dev>
References: <296500@nixpkgs.nixlore.dev> <296500.rc1543879631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296500#discussion_r1545491273
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/router.nix b/nixos/tests/networking/router.nix
> @@ -0,0 +1,82 @@
> +{ networkd }: {config, pkgs, ... }:
> +  let
> +    inherit (pkgs) lib;
> +    qemu-common = import ../../lib/qemu-common.nix { inherit (pkgs) lib pkgs; };

true, I think I just missed that :see_no_evil:
