From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.r8125: 9.014.01 -> 9.015.00
Date: Sat, 15 Mar 2025 07:38:10 +0000
Message-ID: <385800.rc1996631464@nixpkgs.nixlore.dev>
In-Reply-To: <385800.rc1996629677@nixpkgs.nixlore.dev>
References: <385800@nixpkgs.nixlore.dev> <385800.rc1996629677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385800#discussion_r1996631464
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8125/default.nix b/pkgs/os-specific/linux/r8125/default.nix
> @@ -36,17 +32,16 @@ stdenv.mkDerivation rec {
> [...]
> -    homepage = "https://github.com/louistakepillz/r8125";
> -    downloadPage = "https://www.realtek.com/en/component/zoo/category/network-interface-controllers-10-100-1000m-gigabit-ethernet-pci-express-software";
> -    description = "Realtek r8125 driver";
> -    longDescription = ''
> -      A kernel module for Realtek 8125 2.5G network cards.
> -    '';
> -    # r8125 has been integrated into the kernel as of v5.9.1
> -    broken = lib.versionAtLeast kernel.version "5.9.1";

I don't think that's necessary.
In some kernels the driver was available but it was problematic or not working.
By re-including r8125 as kernel module, the problem will be solved in some versions.
It's a bit complicated, I had to experiment with many different kernels.

We should not mark the package as broken.
This version works properly on every kernel.
