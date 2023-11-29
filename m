From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: add option to boot from systemd-stub
Date: Wed, 29 Nov 2023 21:39:34 +0000
Message-ID: <265273.c1832742031@nixpkgs.nixlore.dev>
In-Reply-To: <265273@nixpkgs.nixlore.dev>
References: <265273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265273#issuecomment-1832742031
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco I am aware of these `systemd-boot` PRs. As a `systemd-boot` maintainer for nixpkgs, here are my 2 cents on what a long-term vision for `systemd-boot/secureboot` in nixpkgs can be.
Currently, we have the `systemd-boot-builder.py` backend in `nixpkgs` and `lanzatool` out of tree. In the future, when it has feature parity with our current builder and is deemed stable enough, `lanzatool` will probably replace our current implementation as the `systemd-boot` backend. If/when the PRs you mentioned are merged and land in the `systemd` that we have in nixpkgs, lanzaboot will be able to drop `lanzastub` and instead rely on type 1 boot entries with plugins, which is good because we will be able to use the same stub at upstream.
All these IMHO are long term, a lot of things handled by a lot of different actors still have to work out. 
In the meantime, I don't see why we should not be able to continue to bring new interesting features to `nixpkgs` users. In that specific case, I want to introduce *encrypted initrd secrets* to `nixpkgs`. For this, we need to boot from a stub that is able to locate the credentials in the boot partition, and pack them into a CPIO archive to forward them to stage 1. `systemd-stub` as compatibility for that, `lanzastub` has compatibility for that. I now want to introduce encrypted initrd secrets to nixpkgs and guard the feature under the condition that you are booting from a stub that support them, but I kinda need to introduce booting from a stub that support them in nixpkgs first, and that is `systemd-stub`.
