From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.r8125: 9.014.01 -> 9.015.00
Date: Sat, 15 Mar 2025 07:27:31 +0000
Message-ID: <385800.rc1996629677@nixpkgs.nixlore.dev>
In-Reply-To: <385800.patch.38da6b82f829@nixpkgs.nixlore.dev>
References: <385800@nixpkgs.nixlore.dev> <385800.patch.38da6b82f829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385800#discussion_r1996629677
X-GitHub-Login: JohnRTitor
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

I am not sure the point of building this on newer kernels, if this driver is actually "included". I think this line can be restored?
