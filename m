From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nixos tests build discrepancy
Date: Wed, 27 Mar 2024 12:05:33 +0000
Message-ID: <276816.c2022607332@nixpkgs.nixlore.dev>
In-Reply-To: <276816@nixpkgs.nixlore.dev>
References: <276816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276816#issuecomment-2022607332
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@majiru

> Some tests are unable to be run with 'nix build' due to the use of builtin.currentSystem

`nix build -f nixos/tests/kernel-generic.nix linux_6_1` works fine. What exactly is breaking?

That said, this breaks calling `nix-build nixos/tests/foo.nix` on numerous occasions (tested `kernel-generic.nix`, but I'm pretty sure every instance where `{ system ? builtins.currentSystem }@args: import ./make-test-python.nix ({ ... }: { /* test */ }) args` is used because in that case `args` doesn't contain `system` unless specified via `--arg` on the CLI.

So I'm inclined to revert this.
