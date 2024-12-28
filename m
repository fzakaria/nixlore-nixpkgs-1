From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.libtorch-ffi: Fix the link to libtorch
Date: Sat, 28 Dec 2024 08:53:50 +0000
Message-ID: <367998.c2564272635@nixpkgs.nixlore.dev>
In-Reply-To: <367998@nixpkgs.nixlore.dev>
References: <367998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367998#issuecomment-2564272635
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge @sternenseemann Thank you for great help!
It moved to `configuration-nix.nix`.
For now, hasktorch in the hackage is `0.2.0.1` not `0.2.1.1`, so I updated the version in `configuration-nix.nix`.
In my environment, it works on both macos and linux with CUDA.

```
[junji-hashimoto@nixos:~/git/nixpkgs]$ nix repl
Welcome to Nix 2.18.2. Type :? for help.

nix-repl> :l .
Added 23376 variables.

nix-repl> :u haskellPackages.ghcWithPackages (pkgs: with pkgs; [hasktorch])

[nix-shell:~/git/nixpkgs]$ ghci
GHCi, version 9.6.6: https://www.haskell.org/ghc/  :? for help
ghci> import Torch
ghci> a0 = toCUDA $ ones' [3,3]
ghci> a0 * a0
Tensor Float [3,3] [[ 1.0000   ,  1.0000   ,  1.0000   ],
                    [ 1.0000   ,  1.0000   ,  1.0000   ],
                    [ 1.0000   ,  1.0000   ,  1.0000   ]]

```
