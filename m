From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Wed, 11 Jun 2025 15:49:46 +0000
Message-ID: <408387.c2963346840@nixpkgs.nixlore.dev>
In-Reply-To: <408387@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#issuecomment-2963346840
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This (and Lanzaboote) is a self signed approach, which means you need access to the UEFI interface to put system in setup mode. 



> bc I forgot my uefi passwd (cannot reset) I am able to add sigs tho

You can try resetting CMOS, look for information on your motherboard. Not sure if that'll get rid of the BIOS password but you can try. 

> Is there anyway to get this boot-loader on the install ISO or do I have to do the install on another machine first.

Installation ISOs come with a grub based bootloader, which shouldn't be messed with. 

You can however, try to boot a normal unstable ISO. And pursue manual installation instead of using calameres graphical installer. See NixOS manual for instructions. Manual installation allows you to specify an existing NixOS configuration as well. Just replace the configuration in `/etc/nixos` with your existing configuration.
