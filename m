From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not nixos-install a system with `system.etc.overlay.enable = true`
Date: Wed, 11 Dec 2024 11:05:42 +0000
Message-ID: <319533.c2535541509@nixpkgs.nixlore.dev>
In-Reply-To: <319533@nixpkgs.nixlore.dev>
References: <319533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319533#issuecomment-2535541509
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phaer I was able to hack around this in the installer, however I think the changes are quite invasive (adding environment variables and command line flags to `nixos-enter` and `nixos-install`) and so I didn't make a PR. And if GRUB needs files in `/etc` it wouldn't work anyway, as my "solution" is to avoid touching `/etc` at all (neither creating files nor attempting to mount it) during installation if a special flag is passed (`--no-etc-create`). But for my use cases it works quite nicely:

https://github.com/NixOS/nixpkgs/compare/master...andre4ik3:nixpkgs:andre4ik3-fix-nixos-install-overlay

I think the "proper" solution would be to split installation of bootloader from system activation? Then the activation scripts wouldn't need to run until the first boot, but the bootloader would still be installed.
