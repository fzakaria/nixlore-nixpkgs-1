From: "diegobfernandez" <diegobfernandez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Add -H:PageSize=64K build option on aarch64
Date: Tue, 21 Nov 2023 19:52:06 +0000
Message-ID: <268774.c1821583773@nixpkgs.nixlore.dev>
In-Reply-To: <268774@nixpkgs.nixlore.dev>
References: <268774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268774#issuecomment-1821583773
X-GitHub-Login: diegobfernandez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand your concerns, here is a report of my experience so far with NixOS on M1 Mac and some answers to your questions:

- I have NixOS running on M1 Pro Macbook, installed with instructions, packages and modules (which uses asahi kernel) from https://github.com/tpwrules/nixos-apple-silicon. It's running Hyprland, Firefox, kitty terminal, a bunch of Gnome apps (Nautilus, keyring, Disks, Secrets), rofi, neovim and some other WM utilities. I can report zero issues with those packages/modules.
  On top of the base OS I have the project I currently working on which is flake based. It has Clojure, Docker + a bunch of containers (postgres, opensearch, elasticmq, minio, NodeJS, aws-cli. Here I had  some  issues running a couple of containers but  the fix was a matter of bumping versions with fixes for aarch64 or 64K pages from the images themselves. The only programs so far that I had issues with are babashka and clojure-lsp (I had not checked so far but did after you mentioned it).
  Based on that I would say overall `nixpkgs` is highly compatible with non-4K kernels (e.g.: Asahi).
  I would like to emphasize that the change is not target exclusively to Asahi (although that is my use case). All ARM systems support 4K, 16K and 64K page sizes. 64K is the common denominator and the one that works on all systems.
- For what I read in other issues and fixes there no CPU performance impact. On the other hand there is a marginal increase in memory. I will try to verify the memory increase with babashka compiled both with 4K and 64K and test it in a Raspberry PI Zero  (not the most underpowered device, but should be very representative).
- After your comments I tested `clojure-lsp` which is installed by the flake I mentioned before, it fails with the same message `babashka` was failing before the fix I am proposing here. Which seems to indicate the problem will occur on all derivations that satifies two conditions: uses `buildGraalvmNativeImage` and are installed from cachix. I mention this because the default value for the flag is `-H:PageSize=0` and means "use the page size from the host system". If the nix build infrastructure uses 4K page size kernel that is the default for all packages that does not specify an explicit value.

I hope the info above helps, but I am no expert in native code or OS design for that matter.
