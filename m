From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nixos tests build discrepancy
Date: Wed, 27 Mar 2024 13:26:11 +0000
Message-ID: <276816.c2022763677@nixpkgs.nixlore.dev>
In-Reply-To: <276816@nixpkgs.nixlore.dev>
References: <276816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276816#issuecomment-2022763677
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27

> @majiru
> 
> > Some tests are unable to be run with 'nix build' due to the use of builtin.currentSystem
> 
> `nix build -f nixos/tests/kernel-generic.nix linux_6_1` works fine. What exactly is breaking?
> 

The issue is specifically when tests are invoked like so:
```
nix build '.#nixosTests.opensearch.opensearch'
nix build '.#nixosTests.vscodium.xorg'
...
```

For the specific test you name, kernel-generic, I can reproduce this causing an issue running it how you described but neither of the typical way I know of running tests seems to work:
```
nix-build -A nixosTests.kernel-generic # fails with 'error: linux 4.14 was removed because it will reach its end of life within 23.11'
nix build '.#nixosTests.kernel-generic' # fails to find the derivation
```

My apologies I was not aware tests were invoked with how you described.

> That said, this breaks calling `nix-build nixos/tests/foo.nix` on numerous occasions (tested `kernel-generic.nix`, but I'm pretty sure every instance where `{ system ? builtins.currentSystem }@args: import ./make-test-python.nix ({ ... }: { /* test */ }) args` is used because in that case `args` doesn't contain `system` unless specified via `--arg` on the CLI.
> 

If you have an enumeration of tests that are broken, complete or not, it would be nice to have the list for a future change.

> So I'm inclined to revert this.

We can revert the default for this function, but I would like to keep the other refactors to tests, they do help resolve the issue described at the top of this reply. I can open a PR for that or I can approve one that you open, whichever you like.
