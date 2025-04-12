From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flac: disable `trivialautovarinit` hardening flag
Date: Sat, 12 Apr 2025 09:35:39 +0000
Message-ID: <398027.c2798758990@nixpkgs.nixlore.dev>
In-Reply-To: <398027@nixpkgs.nixlore.dev>
References: <398027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398027#issuecomment-2798758990
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This otherwise causes a test failure for me on gcc/aarch64-linux.

Maybe we should report it upstream instead? Or at least, in addition to turning off that flag.

> This should only affect users of e.g. pkgsExtraHardening

I built 4c882a4400ff, and its parent a78a226ceca9b172abb4688b8aadeb952a7e7ce4, in the default configuration (`nix build -f default.nix pkgs.flac`) on x86_64, and I do get different binaries. However after running them through Diffoscope, the difference is only in store paths of the `flac` package that get embedded in the binary, so I think that’s okay.
