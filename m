From: "dafitt" <dafitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple imports of the same NixOS module not allowed with flake
Date: Wed, 28 Jan 2026 17:20:13 +0000
Message-ID: <340361.c3812698986@nixpkgs.nixlore.dev>
In-Reply-To: <340361@nixpkgs.nixlore.dev>
References: <340361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340361#issuecomment-3812698986
X-GitHub-Login: dafitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'm still running into this issue. Though only on external flake modules (modules not declared within my flake):
```
error: The option `home-manager.users.david.programs.noctalia-shell.package' is defined multiple times while it's expected to be unique.

Definition values:
- In `/nix/store/9z2zfbr0spfp1bhw4k6d4jmi77hvbx51-source/modules/home/terminal-kitty.nix': <derivation noctalia-shell-2026-01-24_d1290cc>
- In `/nix/store/9z2zfbr0spfp1bhw4k6d4jmi77hvbx51-source/modules/home/noctalia.nix': <derivation noctalia-shell-2026-01-24_d1290cc>
Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
I want to achieve the same as @datafoo:

> What is useful is to import the same module (i.e.: `D`) into several modules (i.e.: `B`, `C`) which are themselves imported into one final module (i.e.: `A`):
>
> * A import B
> * A import C
> * B import D
> * C import D
