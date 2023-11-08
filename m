From: "n-riesco" <n-riesco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.05: crun: kernel 6.1.59 breaks compatibility with crun < 1.9.2
Date: Wed, 08 Nov 2023 20:50:05 +0000
Message-ID: <266302.c1802654261@nixpkgs.nixlore.dev>
In-Reply-To: <266302@nixpkgs.nixlore.dev>
References: <266302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266302#issuecomment-1802654261
X-GitHub-Login: n-riesco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is fixed in `podman v4.7.2` from `nixos-unstable` (as it's linked to `crun v1.11.1`).

---

Tested using the following overlay:
```nix
  nixpkgs.overlays = let
    # Ensure <nixos-unstable> is defined:
    #   sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixos-unstable
    # And to update:
    #   sudo nix-channel --update
    nixos-unstable = import <nixos-unstable> {};
  in [
    # Install podman from unstable.
    # See:
    #   https://github.com/NixOS/nixpkgs/issues/266302
    (final: prev: {
      inherit (nixos-unstable.pkgs) podman podman-compose podman-desktop podman-tui;
    })
  ];
```
