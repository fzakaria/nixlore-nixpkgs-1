From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-user-dirs-gtk should be a dependency of nautilus
Date: Thu, 03 Oct 2024 07:15:42 +0000
Message-ID: <346054.c2390693111@nixpkgs.nixlore.dev>
In-Reply-To: <346054@nixpkgs.nixlore.dev>
References: <346054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346054#issuecomment-2390693111
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads-up. I actually saw the discussion in `#gnome-hackers` about it but forgot to make a note.

We currently install `x-u-d` as a part of [GNOME module](https://github.com/NixOS/nixpkgs/blob/14f8e6c62cee1c142d664af48437846c9608bcce/nixos/modules/services/x11/desktop-managers/gnome.nix#L388). But modules are a separate higher-level layer above packages so it will not be present if someone installs Nautilus manually. In fact we are aware of the requirement thanks to bug reports about missing sidebar entries from users who installed it that way. Using Nautilus outside of GNOME is quite common among NixOS users.

Unfortunately, Nix does not have a good way of expressing global dependencies (e.g. systemd, D-Bus service or, in this case, autostart file). Actually, thanks to its store model, Nix allows running programs without needing to install them at all. Though, that means there is not much Nix can do, other than have `nix run` validate declared runtime dependencies – it would be undesirable, if it installed stuff globally behind user’s back.

In the short term, we might want to add a Nautilus NixOS module. Generally, NixOS users will install a package through a module if one is available and we already want it to [simplify installation of extensions](https://github.com/NixOS/nixpkgs/pull/319535). But that will not help users of Nautilus Nix package outside of NixOS so for that, we will need to come up with a protocol to declare global dependencies and modify Nix to verify them on `nix run`.
