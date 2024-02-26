From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ghc: add new compiler version 9.8.2
Date: Mon, 26 Feb 2024 09:45:03 +0000
Message-ID: <291535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291535
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new compiler builds fine. There is one quirk, however, that I don't quite understand. I tried bootstrapping ghc-9.8.2 with `ghc963Binary`, but that combination fails to build the distributed copy of Hadrian -- which constrains `Cabal` to versions >= 3.2 && < 3.9 -- and ghc-9.6.3 comes with Cabal-3.10.x, which is too new. However, Hadrian in ghc-9.8.1 has the exact same constraint and it builds just fine with `ghc963Binary`. I have no clue why that is. As far as I can tell, both builds should fail or both builds should succeed.

Anyhow, I avoided the problem by bootstrapping ghc-9.8.2 with our default `ghc`, which is version 9.4.8 and works fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/291535
base-commit: 7e03e8c8158d84fa66fb3f92389c71fae86516f2
