From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/clevis: stage-1-init: /init: line 570: clevis: not found
Date: Sun, 23 Mar 2025 12:52:51 +0000
Message-ID: <389750.c2746196843@nixpkgs.nixlore.dev>
In-Reply-To: <389750@nixpkgs.nixlore.dev>
References: <389750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389750#issuecomment-2746196843
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What commit of clevis is used currently by the NixOS module (assuming NixOS unstable channel)? I did not find any commits in the nixpkg repository updating Clevis, so I am wondering.

It [uses](https://github.com/NixOS/nixpkgs/blob/395137abb201062f030f92d1efaeb540b561696d/nixos/modules/system/boot/clevis.nix#L25) `boot.initrd.clevis.package` which defaults to `pkgs.clevis`, which [is currently clevis 21](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/cl/clevis/package.nix#L120) in nixos-unstable.

Last updated in November 2024, so given that both your generations above are fairly recent that's probably not it, unless you've used a very old nixos-unstable (or nixos-24.11 release) to build generation 144. This also makes Juliens theory of a reorganized bin directory inside clevis less likely IMO. (according to nvd, there's also no clevis upgrade between 144 and 145)

> How to debug this? Is an overload of the clevis Module enough so that changes of that module travel to initrd?

You can e.g. build with a locally patched nixpkgs (i.e. `flake lock --override-input` if you are using flakes) to test changes here. 
Yes, because the clevis module does the define the initrd. Integration i.e. for the scripted initrd you are using, the binaries should be copied [here](https://github.com/NixOS/nixpkgs/blob/af8e30d594dc3703db1af9f4cec35dbf5faf7cee/nixos/modules/system/boot/clevis.nix#L90)
