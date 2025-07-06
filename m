From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Multiple python versions collision
Date: Sun, 06 Jul 2025 11:59:53 +0000
Message-ID: <369997.c3041379971@nixpkgs.nixlore.dev>
In-Reply-To: <369997@nixpkgs.nixlore.dev>
References: <369997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369997#issuecomment-3041379971
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

E.g.:
```
~ ❯ nix-shell shell.nix
this path will be fetched (41.03 MiB download, 106.33 MiB unpacked):
  /nix/store/xhq29h77qh5rhiwgcbirq1vy8j432qpr-python3-3.13.2
copying path '/nix/store/xhq29h77qh5rhiwgcbirq1vy8j432qpr-python3-3.13.2' from 'https://cache.nixos.org'...

via ❄️  impure (nix-shell) in bash
~ ❯ which python3.13
/nix/store/xhq29h77qh5rhiwgcbirq1vy8j432qpr-python3-3.13.2/bin/python3.13

via ❄️  impure (nix-shell) in bash
~ ❯ which python3.12
/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/bin/python3.12

via ❄️  impure (nix-shell) in bash
~ ❯ which python3
/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/bin/python3

via ❄️  impure (nix-shell) in bash
~ ❯ cat shell.nix
let
  pkgs = import <nixpkgs> {};
  inherit (pkgs) lib;
in pkgs.mkShell {
  buildInputs = [
    (lib.meta.lowPrio pkgs.python312)
    (lib.meta.hiPrio pkgs.python313)
  ];
}

via ❄️  impure (nix-shell) in bash
~ ❯
```
