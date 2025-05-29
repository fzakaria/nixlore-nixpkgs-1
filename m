From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: can't open trash:///
Date: Thu, 29 May 2025 22:44:02 +0000
Message-ID: <412131.c2920745421@nixpkgs.nixlore.dev>
In-Reply-To: <412131@nixpkgs.nixlore.dev>
References: <412131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412131#issuecomment-2920745421
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The services are [started on demand](https://gitlab.gnome.org/GNOME/gvfs/-/blob/master/docs/documentation.md#requirements-running-and-usage) by a program that tries to use gvfs GIO module. Though for the program to be able to see the module, it needs to have it on `GIO_EXTRA_MODULES` path.

For most programs, including Nautilus, we rely on them picking it up from NixOS environment:

https://github.com/NixOS/nixpkgs/blob/5ca04a99bff9bd22fc8be92987aa951e66eaf0af/nixos/modules/services/desktops/gvfs.nix#L52

For some reason, the environment variable from the session no longer reaches Nautilus.

If it resolved, most likely some program that sees gvfs module spawned the service for you.

Though the trash does not even need the service IIRC, just the GIO module.
