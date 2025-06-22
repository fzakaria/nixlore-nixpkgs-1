From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libreoffice (cross-compilation)
Date: Sun, 22 Jun 2025 22:14:05 +0000
Message-ID: <419090.c2994483344@nixpkgs.nixlore.dev>
In-Reply-To: <419090@nixpkgs.nixlore.dev>
References: <419090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419090#issuecomment-2994483344
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have any suggestions on how to debug such errors?

Use `nom` and/or `nix-tree` with `--derivation` to see dependency graphs when building something. Use `--keep-going` so all failures can happen. With that flag nix will only quit trying when the critical chain fails, not just after a single failure. In this case, the command would become `nom-build '<nixpkgs>' -I nixpkgs=channel:nixos-unstable --arg crossSystem '{ config = "aarch64-unknown-linux-gnu"; }' -A libreoffice --keep-going`. Do notice that this would entail cross-compiling ~400 or so packages.

Also, I don't know whether or not this is a kind of thing we as nixpkgs actually support, arbitrarily cross-compiling random big software packages...
