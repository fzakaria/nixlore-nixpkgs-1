From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia.withPackages: Disable pretty terminal output during nix build
Date: Fri, 03 May 2024 14:31:45 +0000
Message-ID: <308816.c2093142813@nixpkgs.nixlore.dev>
In-Reply-To: <308816@nixpkgs.nixlore.dev>
References: <308816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308816#issuecomment-2093142813
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference:

https://github.com/JuliaLang/julia/blob/2d87ce3a8d5aff9a67e5294bffe69ccb93cf1217/base/precompilation.jl#L343

Slightly unfortunate that it seems the tty check is failing, which feels like a bug, but I could also imagine that nix is actually allocating a tty? Not sure if there is some other way of achieving the same effect.

Note that inhibiting `canfancyprint` doesn't currently appear to eliminate colours, so those remain, which seems to suit the uses in nix from what I've seen

/cc @NickCao @thomasjm
