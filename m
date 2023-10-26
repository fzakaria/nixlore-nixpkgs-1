From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rebuildable system & appliance
Date: Thu, 26 Oct 2023 09:57:55 +0000
Message-ID: <263462.c1780796193@nixpkgs.nixlore.dev>
In-Reply-To: <263462@nixpkgs.nixlore.dev>
References: <263462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263462#issuecomment-1780796193
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, for a hardware appliance you probably want to have more drivers and some upgrade mechanism.

I should've made this clearer: the update mechanism I envision is image-based A/B booting via the systemd toolchain. At the center of this is systemd-sysupdate for which I have added a module in a previous PR https://github.com/NixOS/nixpkgs/pull/243995 In this universe you would receive a completely new store image instead of only a new store closure, so Nix isn't necessary at all. 

You would build images with the repart builder which I have also already added in a previous PR: https://github.com/NixOS/nixpkgs/pull/245250

Hardware and virtual appliance in this world are the same, you can update them the same way. However with a virtual appliance, you can also just completely exchange the disk image (but then you don't get the automatic fallback from systemd-boot and systemd-bless-boot)
