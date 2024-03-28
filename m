From: "bltavares" <bltavares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsStatic.perl` (Perl interpreter statically linked to Musl libc)
Date: Thu, 28 Mar 2024 00:46:01 +0000
Message-ID: <295608.c2024209622@nixpkgs.nixlore.dev>
In-Reply-To: <295608@nixpkgs.nixlore.dev>
References: <295608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295608#issuecomment-2024209622
X-GitHub-Login: bltavares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still waiting on my Linux VM to finish compiling the world, which sounds like a good scenario.

Meanwhile I came across a chain of ~yaks~ issues on MacOS that prevents `pkgsStatic.perl` to cross-compile due to case-sensitiveness of the filesystem, even after enabling it. https://github.com/NixOS/nixpkgs/issues/113985#issuecomment-785024419 -> https://github.com/NixOS/nix/issues/1446 -> https://github.com/NixOS/nix/issues/9318

PS: Another ~yak~ issue appeared after being able to move `nix-daemon` to a `TMPDIR` that is case-sensitive:

Another yak to be shaved
```
       > Guessing build platform ... aarch64-apple-darwin
       > Configuring for a native build
       > Checking perl version ... perl5-5.38.2
       > Checking for cc ... aarch64-apple-darwin-clang
       > Checking for ar ... aarch64-apple-darwin-ar
       > Checking for nm ... aarch64-apple-darwin-nm
       > Checking for ranlib ... aarch64-apple-darwin-ranlib
       > Checking for readelf ... none found
       > ERROR: Cannot find readelf
```
I'm waiting for the Linux build to conclude in order to open a Pull Request.
