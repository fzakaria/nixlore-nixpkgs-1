From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Sat, 22 Feb 2025 19:28:59 +0000
Message-ID: <380683.c2676362815@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2676362815
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hold on, I managed to set up to test it, and something's going wrong. I can confirm that GNU Coreutils `chmod` has the `-h` option even on Linux, but for some reason in testing [I'm getting an error saying that option doesn't exist](https://github.com/Rhys-T/nur-packages/actions/runs/13475419596/job/37653991541#step:8:60896). I think it's bootstrapping using ~~Busybox or something~~ - it's getting an error from `/nix/store/kaajn8nlqn0m370k5km7pikr5ky7ji08-bootstrap-stage2-stdenv-linux/setup`. I'll have to figure out how to handle that case.

**Edit**: No, it's Coreutils, it's just an older version - it's bootstrapping using 9.4, and `-h` was only added in 9.5. Meanwhile, [the macOS test is failing somewhere else entirely](https://github.com/Rhys-T/nur-packages/actions/runs/13475419596/job/37653991672#step:8:108974), in code that shouldn't have _anything_ to do with these changes - it's claiming `ffi_prep_closure` is undeclared while it's trying to build Python's `ctypes` module!

**Edit 2**: [Ah, the `ffi_prep_closure` thing was already happening in staging before my changes.](https://hydra.nixos.org/build/290785380/nixlog/1)
