From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixStatic (bash: Argument list too long)
Date: Mon, 09 Dec 2024 17:12:21 +0000
Message-ID: <357949.c2528781690@nixpkgs.nixlore.dev>
In-Reply-To: <357949@nixpkgs.nixlore.dev>
References: <357949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357949#issuecomment-2528781690
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does one actually build `nixStatic` without a full installation of Nix, such as with the Nix official docker image?

The Hydra job [`nix:master:buildStatic.x86_64-linux`](https://hydra.nixos.org/job/nixpkgs/trunk/nixStatic.x86_64-linux/all) (for the Nix project, building the Nix `master` branch) builds the static Nix binary on Nix `master`. This URL downloads the binary: https://hydra.nixos.org/job/nix/master/buildStatic.x86_64-linux/latest/download-by-type/file/binary-dist As Eelco Dolstra suggested in the NixOS Discourse reply: https://discourse.nixos.org/t/building-a-statically-linked-nix-for-hpc-environments/10865/16

The Hydra jobs [`nixpkgs:trunk:nixStatic.x86_64-linux`](https://hydra.nixos.org/job/nixpkgs/trunk/nixStatic.x86_64-linux/all) and [`nixos:release-24.05:nixpkgs.nixStatic.x86_64-linux`](https://hydra.nixos.org/job/nixos/release-24.05/nixpkgs.nixStatic.x86_64-linux/all) builds the `nixStatic` package from Nixpkgs `release-24.05` and `master`, respectively. The Nixpkgs 24.11 one is failing due to this issue. It's a bit more complicated to get the binary without a working `nix` command. Here's a way provided by Felix Uhl: https://discourse.nixos.org/t/where-can-i-get-a-statically-built-nix/34253/6
