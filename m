From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Mon, 27 Jul 2026 04:18:01 +0000
Message-ID: <317026.rc3654369336@nixpkgs.nixlore.dev>
In-Reply-To: <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r3654369336
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/builder/install.rs b/pkgs/by-name/in/install-grub-ng/src/builder/install.rs

This section does not handle `NIXOS_INSTALL_BOOTLOADER` correctly which forces GRUB reinstall. The `NIXOS_INSTALL_GRUB -> NIXOS_INSTALL_BOOTLOADER` conversion should happen before the `grub_state.update` check, and installation should happen if either `grub_state.update` is true or `NIXOS_INSTALL_BOOTLOADER` is set.
