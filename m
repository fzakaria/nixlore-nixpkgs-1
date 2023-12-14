From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] In-kernel Rust on Linux (Optional) (2nd Attempt)
Date: Thu, 14 Dec 2023 12:55:06 +0000
Message-ID: <272029.rc1426683553@nixpkgs.nixlore.dev>
In-Reply-To: <272029.rc1426673873@nixpkgs.nixlore.dev>
References: <272029@nixpkgs.nixlore.dev> <272029.rc1426673873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272029#discussion_r1426683553
X-GitHub-Login: blitz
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

I used 6.6 specifically, because newer versions require finding the right patches and that would block updating `latest`. Since 6.6 is a LTS version, we should be good here for a long time and I expect Rust support for `latest` to be in a much better shape as 2024 progresses.

And yes, you can count on me fixing this if it breaks. :+1:
