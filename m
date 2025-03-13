From: "aravindhv10" <aravindhv10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microphone not working on NixOS 24.11
Date: Thu, 13 Mar 2025 16:39:20 +0000
Message-ID: <365577.c2721932692@nixpkgs.nixlore.dev>
In-Reply-To: <365577@nixpkgs.nixlore.dev>
References: <365577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365577#issuecomment-2721932692
X-GitHub-Login: aravindhv10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too have run into the same bug and can confirm the issue is with the kernel used in nixos (I tried the latest 6.6, 6.12 & 6.13-xanmod series and all 3 of them from nixos repos have this bug). I managed to hack together a crude arrangement where i booted into nixos using the debian 6.12.13-x64v3-xanmod1 kernel and the mic works fine with this.

The config files are here:

https://gitlab.com/aravindhv101/config_storage/-/blob/main/nixos/configuration.nix?ref_type=heads

https://gitlab.com/aravindhv101/config_storage/-/blob/main/nixos/hardware-configuration.nix?ref_type=heads

I had to manually copy the modules directory over from debian into the /run/current-system/kernel-modules/lib/modules/ folder after mounting it rw and reboot into the debian kernel.

I too have an asus laptop with AMD Ryzen 5 5500U with Radeon Graphics APU and Advanced Micro Devices, Inc. [AMD/ATI] Renoir Radeon High Definition Audio Controller
