From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: fix cross compiling
Date: Sat, 15 Jun 2024 00:40:17 +0000
Message-ID: <317477.c2168995472@nixpkgs.nixlore.dev>
In-Reply-To: <317477@nixpkgs.nixlore.dev>
References: <317477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317477#issuecomment-2168995472
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the solution which was merged breaks some of the targets i listed [here](https://github.com/NixOS/nixpkgs/pull/317477#discussion_r1628200526), e.g. `nix-build -A pkgsCross.riscv64.libvpx`. sorry, i should have noted that -- i thought i'd be able to explore a fix that leverages some of the target mappings in `lib/system/` instead of asking Tristan to special-case _every_ system in that list, but i got busy elsewhere :-(

i think those platforms are less used than the arm ones, so we're probably still in a better situation than before, and no need to revert it? but apologies if this does break anyone's config.
