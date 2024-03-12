From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Tue, 12 Mar 2024 10:28:29 +0000
Message-ID: <292472.rc1521218771@nixpkgs.nixlore.dev>
In-Reply-To: <292472.rc1518990879@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.rc1518990879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1521218771
X-GitHub-Login: Ma27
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

`mkRemovedOptionModule` with a good description?
My expectation would be otherwise that I can rename the option in my config and call it a day.

That said, perhaps it's good to keep `extraConfig` for one more release?
