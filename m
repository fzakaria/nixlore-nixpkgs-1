From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not nixos-install a system with `system.etc.overlay.enable = true`
Date: Wed, 11 Dec 2024 10:52:47 +0000
Message-ID: <319533.c2535513048@nixpkgs.nixlore.dev>
In-Reply-To: <319533@nixpkgs.nixlore.dev>
References: <319533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319533#issuecomment-2535513048
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andre4ik3 I think your example works because you are using EFI boot with systemd-boot which doesn't require /etc for installation. So it succeeds to install your NixOS closure and bootloader. It then fails to complete activation and do things like setting a root password. 
If you don't need that activation you still end up with a bootable system and should be then be able to rebuild that system without running into this issue again.

It's still blocking installation for users who i.e. boot with grub or require the activation during installation to succeed for some reason (such as setting a root password)
