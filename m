From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-rpi-6.6.31-stable_20240529-modules-shrunk
Date: Mon, 30 Sep 2024 15:00:30 +0000
Message-ID: <344963.c2383457322@nixpkgs.nixlore.dev>
In-Reply-To: <344963@nixpkgs.nixlore.dev>
References: <344963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344963#issuecomment-2383457322
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual actual fix is to have a better heuristic here than checking for RISC-V 64 and armv7:

https://github.com/NixOS/nixpkgs/blob/4cffff1c550aef6792a8c746e5a965bfa86af34f/nixos/modules/system/boot/systemd/tpm2.nix#L69-L71

In Nixpkgs we can check if a certain package is available on the host system using `lib.meta.availableOn stdenv.hostPlatform <package>`. I'd love to see something like this for kernel modules, but I don't think we have the metadata for that in Nixpkgs.
