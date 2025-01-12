From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arpack-mpi: workaround darwin link error / append '-mpi' to pname
Date: Sun, 12 Jan 2025 14:20:50 +0000
Message-ID: <371421.c2585754156@nixpkgs.nixlore.dev>
In-Reply-To: <371421@nixpkgs.nixlore.dev>
References: <371421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371421#issuecomment-2585754156
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not making any judgements. Is this helpful? Anything broke or is this only improvement?

well -- the failures are unrelated. the only thing which changed for `arpack` is adding `(lib.cmakeBool "TESTS" finalAttrs.doCheck)` and  `TESTS` defaults to `ON` in the `CMakeLists.txt` so with `doCheck`   true the result is the same even if the strings cause the derivation to change.  I don't think anything uses the `arpack-mpi` attribute yet.

just looking at linux failures. skytemple is broken on master: https://hydra.nixos.org/build/284315132 as is https://hydra.nixos.org/build/284314861 and that octavePackage is also broken. https://hydra.nixos.org/build/285062344 is arpack-mpi on aarch64-linux which is broken.

on darwin octave shouldn't be broken (I initially fixed this package a month ago to fix octave)-- if this is on the community builder perhaps there as a gc collection while octave was building as it builds fine on my system and there really aren't any changes to `arpack` in this PR.
