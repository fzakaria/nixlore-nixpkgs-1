From: "prtzl" <prtzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add gcc-arm-embedded-14
Date: Sun, 09 Mar 2025 18:35:42 +0000
Message-ID: <385908.c2709007518@nixpkgs.nixlore.dev>
In-Reply-To: <385908@nixpkgs.nixlore.dev>
References: <385908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385908#issuecomment-2709007518
X-GitHub-Login: prtzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mattkang  I see that gcc is cached, but gdb is **not**. It would make sense to cache it as well (i could not see it in jobs [here](https://hydra.nixos.org/jobset/nixpkgs/cross-trunk#tabs-jobs)). I don't know who to contact about this :/

Running:
```
nix shell nixpkgs#pkgsCross.arm-embedded.buildPackages.gcc
```
pulls from cache. In this example, `nixpkgs` is my `nixos-24.11` stable branch for my system. `unstable` would work the same.

Running:
```
nix shell nixpkgs#pkgsCross.arm-embedded.buildPackages.gdb
```
pull the source and starts building, which takes time (a bit over 2min on my 8-core ryzen).
