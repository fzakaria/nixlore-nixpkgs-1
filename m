From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Sun, 10 Mar 2024 21:54:07 +0000
Message-ID: <292472.rc1518991641@nixpkgs.nixlore.dev>
In-Reply-To: <292472.r1926708866@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.r1926708866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1518991641
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
> @@ -300,26 +184,23 @@ let
> [...]
> -          useNetworkd = networkd;
> -          useDHCP = false;
>            bonds.bond0 = {
>              interfaces = [ "enp1s0" "enp2s0" ];
>              driverOptions.mode = "802.3ad";
>            };
> -          interfaces.bond0.ipv4.addresses = mkOverride 0
> +          interfaces.bond0.ipv4.addresses = lib.mkOverride 0

would it be possible to move these `with lib` changes into a separate pr that can be insta merged? or at least a separate commit? (can use git-revise, jujutsu, or similar to do that semi easily)
