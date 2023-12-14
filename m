From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] In-kernel Rust on Linux (Optional) (2nd Attempt)
Date: Thu, 14 Dec 2023 12:45:28 +0000
Message-ID: <272029.rc1426673873@nixpkgs.nixlore.dev>
In-Reply-To: <272029.patch.d1f33201effb@nixpkgs.nixlore.dev>
References: <272029@nixpkgs.nixlore.dev> <272029.patch.d1f33201effb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272029#discussion_r1426673873
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kernel-rust.nix b/nixos/tests/kernel-rust.nix
> @@ -0,0 +1,30 @@
> [...]
> +  name = "kernel-rust";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ blitz ];
> +  };
> +
> +  nodes.machine = { config, pkgs, ... }:
> +    {
> +      boot.kernelPackages = pkgs.linuxPackages_6_6;

nit: we should maybe use `latest` here because 6_6 might disappear at some point, or I can count on you updating it when it starts breaking.
