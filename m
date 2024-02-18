From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make `dockerTools.buildImageWithNixDb` reproducible
Date: Sun, 18 Feb 2024 23:10:17 +0000
Message-ID: <289840.c1951477821@nixpkgs.nixlore.dev>
In-Reply-To: <289840@nixpkgs.nixlore.dev>
References: <289840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289840#issuecomment-1951477821
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [nixpkgs-review] seems to overload my local nix VM

You can skip nixpkgs-review. The relevant test here is `nix-build -A nixosTests.docker-tools` aka `nixos/tests/docker-tools.nix` and its support file `pkgs/build-support/docker/examples.nix`.
Do you have nested virtualisation - ie hardware virtualization extensions available within the VM?
Alternatively, if you're on macOS, you could rebase onto https://github.com/NixOS/nixpkgs/pull/282401 for a bit so that you can cut out the intermediate VM and run the test driver on macOS natively.
