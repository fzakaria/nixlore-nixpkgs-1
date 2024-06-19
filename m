From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] haskellPackages: another round of mass-rebuilds
Date: Wed, 19 Jun 2024 01:20:13 +0000
Message-ID: <318363.c2177344723@nixpkgs.nixlore.dev>
In-Reply-To: <318363@nixpkgs.nixlore.dev>
References: <318363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318363#issuecomment-2177344723
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `haskell.compiler.native-bignum.ghc982.aarch64-darwin`: 076e3657a438979737f0df6b8e918a3a32e6305a is the first bad commit. This means it can be a lot of things (including something strange like store path corruption). Failing job is: https://hydra.nixos.org/build/263098925 (restarted again just to be sure).

Edit: The [diff to master](https://github.com/user-attachments/files/15894201/ghc-native-bignum-diff.txt) (where the jobs succeeds).

Edit 2: Seems to be a flaky failure I was able to build it locally. Hopefully Hydra will manage the same…
