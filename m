From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Tue, 02 Apr 2024 00:21:03 +0000
Message-ID: <292472.rc1546994061@nixpkgs.nixlore.dev>
In-Reply-To: <292472.rc1545491376@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.rc1545491376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1546994061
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

Agreed + parsing a ini and converting it to nix is fairly trivial for any usecase where the config is more then like 5 lines, I basically automated that in https://github.com/Janik-Haag/nm2nix/pull/6
