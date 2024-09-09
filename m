From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: avoid rebuilding the initrd every time the etc contents change
Date: Mon, 09 Sep 2024 10:03:45 +0000
Message-ID: <340722.rc1749970642@nixpkgs.nixlore.dev>
In-Reply-To: <340722.patch.a4f7868edf40@nixpkgs.nixlore.dev>
References: <340722@nixpkgs.nixlore.dev> <340722.patch.a4f7868edf40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340722#discussion_r1749970642
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/activation/etc-overlay-immutable.nix b/nixos/tests/activation/etc-overlay-immutable.nix
> @@ -23,6 +23,15 @@
>      specialisation.new-generation.configuration = {
>        environment.etc."newgen".text = "newgen";
>      };
> +
> +    assertions = lib.mkIf (lib.length (lib.attrNames config.specialisation) > 0) [

This `mkIf` is needed because otherwise this assertion is also added to the specialisations, which leads to an error because they don't have any specialisations themselves.
