From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Tue, 20 Aug 2024 22:10:27 +0000
Message-ID: <324911.c2299848169@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2299848169
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, I found that I can't get Dom0 booting properly if it's a legacy BIOS installation of NixOS. Relevant `dmesg` outputs on the same hardware (i7-9700 with B360M):

My understanding of these changes were that they enabled `systemd-boot` to boot Xen, I don't think there is provision for other bootloaders currently, and `systemd-boot` is UEFI-only as far as I know. Are you using GRUB? I suspect to properly support legacy boot GRUB support would be needed.
