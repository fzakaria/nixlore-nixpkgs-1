From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Fri, 13 Feb 2026 14:35:22 +0000
Message-ID: <404864.c3897552493@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#issuecomment-3897552493
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I think it's >100 and just GitHub capping the results. I have not verified but believe that `pkgs.systemd` is `staging` size even if you don't rebuild minimal/libs. If so, it cannot depend on any existing kernel package as things stand.

After further discussion on Matrix and some thought I believe we should do a treewide to fix all dependencies on `pkgs.systemd` to use the libs package (preferably with `libsystemd` and `libudev` split outputs, if we are going to introduce many more users, as the conflation causes contributor confusion and portability issues at present), move `systemd` into `linuxPackages`,  make NixOS fetch it from the kernel package set, and turn `pkgs.systemd` into a warning alias that can't be used in-tree.

This produces the best results for build closures, the Hydra/cache waste is minimal and "honest" with regards to the pitfalls of what upstream is committed to, and will improve the dependencies situation throughout the tree.

Caveats:

* Anything that depends on `pkgs.systemd` to e.g. get the path to `systemctl(1)` won't be able to do that any more. That's fine; that ought to be late-bound anyway.

* If we depend on `pkgs.systemd` at build time for things like configuration verification, that adds a bonus kernel build to uncached cross scenarios. Probably acceptable, and the "ideal" solution in that case would be to improve the modularization of the systemd build (which is admittedly a perennial problem).

The only alternative I can see, if I'm not wrong about the rebuild numbers, is to build a kernel from `linuxHeaders.src` *just* to extract BTF information from it. I think that's a bit silly, and it will mean that people doing cross or not using the cache have to build two kernels for every NixOS system purely because of misdeclared dependencies. So I believe we should do the treewide.
