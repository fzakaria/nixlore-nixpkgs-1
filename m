From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Sat, 16 Mar 2024 20:44:03 +0000
Message-ID: <292472.rc1527255653@nixpkgs.nixlore.dev>
In-Reply-To: <292472.rc1518990879@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.rc1518990879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1527255653
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -454,8 +436,16 @@ in
> [...]
> -    (mkRenamedOptionModule [ "networking" "networkmanager" "useDnsmasq" ] [ "networking" "networkmanager" "dns" ])
> +      [ "networking" "networkmanager" "plugins" ]
> +    )
> +    (mkRenamedOptionModule
> +      [ "networking" "networkmanager" "useDnsmasq" ]
> +      [ "networking" "networkmanager" "dns" ]
> +    )
> +    (mkRenamedOptionModule

> That said, perhaps it's good to keep extraConfig for one more release?

I can almost certainly guarantee you that everyone will just forgot about it until then, so I would either do it now or leave it as is, but I don't have hard opinions on this.

> mkRemovedOptionModule with a good description?

sounds good to me.
