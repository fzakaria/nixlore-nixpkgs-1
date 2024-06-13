From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] duckdb: add maintainer; fix: cross, cmake install dirs; remove update script
Date: Thu, 13 Jun 2024 00:45:12 +0000
Message-ID: <319030.c2164149195@nixpkgs.nixlore.dev>
In-Reply-To: <319030@nixpkgs.nixlore.dev>
References: <319030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319030#issuecomment-2164149195
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben
>  https://dpaste.com/7ZWHY3XW5
> I think my build failure is due to OOM + tmpfs. Will isolate.

the link above is from a `nix-build -A python3Packages.duckdb` and as it is compiling, the changes i added to fetchFromGitHub didn't break the hash and the only other change to the python build is to just change how the `OVERRIDE_GIT_DESCRIBE` env var is set. so neither of which should be causing gcc to segfault or the build to not respect `NIX_BUILD_CORES`. I'd expect the same issue building on master.

perhaps try `nix-build` specifying less cores `--cores num` and one job `-j 1 `. can pass to nixpkgs-review like: `nixpkgs-review pr 319030 --build-args "-j 1 --cores 12"`
