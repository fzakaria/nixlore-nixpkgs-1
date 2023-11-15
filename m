From: "nix-julia" <nix-julia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8188eus: unstable-2022-03-19 -> unstable-2023-09-21
Date: Wed, 15 Nov 2023 21:06:03 +0000
Message-ID: <266311.rc1394801577@nixpkgs.nixlore.dev>
In-Reply-To: <266311.rc1394423454@nixpkgs.nixlore.dev>
References: <266311@nixpkgs.nixlore.dev> <266311.rc1394423454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266311#discussion_r1394801577
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix b/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
> @@ -40,6 +35,6 @@ stdenv.mkDerivation {
>      homepage = "https://github.com/aircrack-ng/rtl8188eus";
>      license = licenses.gpl2Only;
>      maintainers = with maintainers; [ fortuneteller2k ];
> -    broken = (lib.versionAtLeast kernel.version "5.17") || ((lib.versions.majorMinor kernel.version) == "5.4" && kernel.isHardened);
> +    broken = (lib.versionAtLeast kernel.version "6.6") || ((lib.versions.majorMinor kernel.version) == "5.4" && kernel.isHardened);

the broken attr has two parts, i don't know anything about second part (v5.4) so just didn't change it
but about first part as [Readme](https://github.com/aircrack-ng/rtl8188eus#supports) said it supports up to kernel v6.5+ so by below code i meant that if someone has kernel newer than v6.5 (like 6.6) this package would be broken but should be ok for 6.1 or 6.5
```nix
lib.versionAtLeast kernel.version "6.6"
```
please correct me if this code is not what i was thinking
