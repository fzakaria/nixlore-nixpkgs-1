From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Sun, 10 Mar 2024 22:48:56 +0000
Message-ID: <292472.rc1519000266@nixpkgs.nixlore.dev>
In-Reply-To: <292472.rc1518991408@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.rc1518991408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1519000266
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
> @@ -139,35 +57,23 @@ let
> [...]
> -
> -              router.wait_until_succeeds("ping -c 1 192.168.2.1")
>                router.wait_until_succeeds("ping -c 1 192.168.2.2")
>  
>            with subtest("Test default gateway"):
> -              router.wait_until_succeeds("ping -c 1 192.168.3.1")
>                client.wait_until_succeeds("ping -c 1 192.168.3.1")
> -              router.wait_until_succeeds("ping -c 1 fd00:1234:5678:3::1")

In my opinion it doesn't make sense for a machine to ping it self if the other thest vm is able to communicate with the corresponding ip so I removed the lines where that was done.
