From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Sun, 17 Mar 2024 20:23:17 +0000
Message-ID: <292472.rc1527607937@nixpkgs.nixlore.dev>
In-Reply-To: <292472.rc1518990879@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.rc1518990879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1527607937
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

I changed it to `mkRemovedOptionModule` (not sure if the markdown works there).
> > I can almost certainly guarantee you that everyone will just forgot about it until then

> I mean, it should give an annoying warning to make sure that this won't happen ;)

I meant if we do not rename extraConfig to settings that no body will remember to rename it later.
But I probably just misunderstood: "That said, perhaps it's good to keep extraConfig for one more release?"
