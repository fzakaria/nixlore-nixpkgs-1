From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: avoid rebuilding the initrd every time the etc contents change
Date: Thu, 10 Oct 2024 09:05:53 +0000
Message-ID: <340722.rc1795020193@nixpkgs.nixlore.dev>
In-Reply-To: <340722.rc1749970642@nixpkgs.nixlore.dev>
References: <340722@nixpkgs.nixlore.dev> <340722.rc1749970642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340722#discussion_r1795020193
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

Done.
