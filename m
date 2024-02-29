From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode, vscodium: `--help` errors out
Date: Thu, 29 Feb 2024 05:52:12 +0000
Message-ID: <292182.c1970457079@nixpkgs.nixlore.dev>
In-Reply-To: <292182@nixpkgs.nixlore.dev>
References: <292182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292182#issuecomment-1970457079
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the flake-baesd reproduction on the latest commit of Nixpkgs:

```console
nixpkgs_timeshift (9289da8) [$]
❯ nix run .#vscodium -- --help
Invalid array length

nixpkgs_timeshift (9289da8) [$] took 2m34s
❯ echo "$?"
1

nixpkgs_timeshift (9289da8) [$]
❯ NIXPKGS_ALLOW_UNFREE=1 nix run --impure .#vscode -- --help
Invalid array length

nixpkgs_timeshift (9289da8) [$] took 2m6s
❯ echo "$?"
1
```

And here on `nixos-23.11`:
```console
~ on  shamrock-dotfiles-try-instantnix [✘!?] took 9m52s
❯ nix run github:NixOS/nixpkgs/nixos-23.11#vscodium -- --help

#
# Fatal error in , line 0
# Fatal JavaScript invalid size error 169220804 (see crbug.com/1201626)
#
#
#
#FailureMessage Object: 0x7fff469d2d80
/nix/store/7v3ycrvrmf5c63s75k2xz4c539i4dbrw-vscodium-1.84.2.23317/bin/.codium-wrapped: line 63: 55930 Trace/breakpoint trap   (core dumped) ELECTRON_RUN_AS_NODE=1 "$ELECTRON" "$CLI" --ms-enable-electron-run-as-node "$@"

~ on  shamrock-dotfiles-try-instantnix [✘!?] took 3m37s
❯ NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:NixOS/nixpkgs/nixos-23.11#vscode -- --help


#
# Fatal error in , line 0
# Fatal JavaScript invalid size error 169220804 (see crbug.com/1201626)
#
#
#
#FailureMessage Object: 0x7fff79ca9580
/nix/store/s8rv3v9ddz1c68kplnl86207dail89xv-vscode-1.85.2/bin/.code-wrapped: line 63: 59499 Trace/breakpoint trap   (core dumped) ELECTRON_RUN_AS_NODE=1 "$ELECTRON" "$CLI" --ms-enable-electron-run-as-node "$@"
~ on  shamrock-dotfiles-try-instantnix [✘!?] took 1m39s
❯ echo $?
133
```

The pure evaluation result should be independent to channel updates, and it should be quite reproducible unless the packages are not self-contained.
