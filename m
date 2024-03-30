From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Sat, 30 Mar 2024 23:00:48 +0000
Message-ID: <292472.rc1545508418@nixpkgs.nixlore.dev>
In-Reply-To: <292472.rc1545491376@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.rc1545491376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1545508418
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -169,11 +151,11 @@ in
>          '';
>        };
>  
> -      extraConfig = mkOption {
> -        type = types.lines;
> -        default = "";

Changing to settings is the preferred key if every value can be defined using nix data structures and it's the "RFC42 style". Changing the name also doesn't really matter here since the option would break either way because the datatype was changed.
