From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.network: add support for [Network] UseDomains=
Date: Wed, 21 Aug 2024 19:48:27 +0000
Message-ID: <336371.rc1725673307@nixpkgs.nixlore.dev>
In-Reply-To: <336371.patch.4b998d179f24@nixpkgs.nixlore.dev>
References: <336371@nixpkgs.nixlore.dev> <336371.patch.4b998d179f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336371#discussion_r1725673307
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -28,6 +29,7 @@ let
>          (assertValueOneOf "IPv6PrivacyExtensions" (boolValues ++ ["prefer-public" "kernel"]))
>          (assertValueOneOf "IPv4Forwarding" boolValues)
>          (assertValueOneOf "IPv6Forwarding" boolValues)
> +        (assertValueOneOf "UseDomains" boolValues ++ ["route"])

This way without the parentheses around `boolValues ++ ["route"]` breaks, as it tries to combine the function with the list. Can you add the parentheses like in line 29, please?

For the future: You can also run a nixos test for systemd networkd with `nix-build -A nixosTests.systemd-networkd` in the nixpkgs directory
