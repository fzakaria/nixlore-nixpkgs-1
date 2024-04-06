From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.arrow: workaround to reduce future`arrow-cpp` mismatches and fix build for `darwin`
Date: Sat, 06 Apr 2024 10:02:20 +0000
Message-ID: <294933.c2041036531@nixpkgs.nixlore.dev>
In-Reply-To: <294933@nixpkgs.nixlore.dev>
References: <294933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294933#issuecomment-2041036531
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Now it works and does not use the override.
> 
> But it will if there's a mismatch, right? I really like this approach

Yeah. In case major(arrow-cpp) > major(rPackages.arrow), then we now need to manually update the hash. I have an idea for part of @Kupac is suggesting. We could have a trigger via a bot that opens a PR in nixpkgs, via a CI that fetches https://raw.githubusercontent.com/rstats-on-nix/nixpkgs/r-daily/pkgs/development/r-modules/cran-packages.nix and compares that to the nixpkgs upstream main branch, and also parses the version of arrow-cpp via Nixpkgs whether that one advances. Ideally, we'd have a shiny dashboard that would remind us that we need a manual update, something along what @b-rodrigues has started :-)
