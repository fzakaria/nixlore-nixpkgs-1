From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vm build via linux-builder vm sometimes fails on macOS when copying files to nix-store-image
Date: Sat, 02 Mar 2024 16:28:57 +0000
Message-ID: <292737.c1974844255@nixpkgs.nixlore.dev>
In-Reply-To: <292737@nixpkgs.nixlore.dev>
References: <292737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292737#issuecomment-1974844255
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like  `nixos/lib/make-disk-image.nix` makes an estimate that's too small when producing the image for the nix store (`useNixStoreImage`, `nixos/modules/virtualisation/qemu-vm.nix`).
