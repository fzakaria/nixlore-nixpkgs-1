From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Sun, 10 Mar 2024 21:48:39 +0000
Message-ID: <292472.rc1518990879@nixpkgs.nixlore.dev>
In-Reply-To: <292472.patch.8612ed1ee9be@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.patch.8612ed1ee9be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1518990879
X-GitHub-Login: lf-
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

hmmm i don't think it's quite a rename, this is a semantic change to be an attr set that should have a nicer message and probably stop evaluation saying how to fix it.
