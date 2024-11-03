From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/binfmt: Add option to use static emulators when available
Date: Sun, 03 Nov 2024 09:01:07 +0000
Message-ID: <334859.c2453350215@nixpkgs.nixlore.dev>
In-Reply-To: <334859@nixpkgs.nixlore.dev>
References: <334859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334859#issuecomment-2453350215
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4658a06076ea881730dbb7acee879e90dcc435f5 has a downside: the closure size of QEMU is now bigger, since the package now contains 34 emulators instead of just one. To measure this, I added `qemu-user-orig-aarch64 = qemu.override { smartcardSupport = false; spiceSupport = false; openGLSupport = false; virglSupport = false; vncSupport = false; gtkSupport = false; sdlSupport = false; pulseSupport = false; smbdSupport = false; seccompSupport = false; hostCpuTargets = [ "aarch64-linux-user" ]; };` and `qemu-user-aarch64 = qemu-user.override { hostCpuTargets = [ "aarch64-linux-user" ]; };` to `pkgs/top-level/all-packages.nix`, built the two new packages and `qemu-user` and looked at the result with `nix-tree ./result`. The original `qemu-user` that was used before 4658a06076ea881730dbb7acee879e90dcc435f5 (built with a current Nixpkgs version) has a NAR size of 48.55 MiB and a total closure size of 135.71 MiB, while `qemu-user` has a NAR size of 112.63 MiB and a total closure size of 163.54 MiB. The size increase was less than I expected. But if we take `qemu-user` and let it build only for one architecture, we can make it much smaller than even the original `qemu-user` version, coming in with a NAR size of only 6.51 MiB and a total closure size of 57.42 MiB.

I'm not sure how to do it better though. If we go back to overriding `qemu` in `lib/systems/default.nix`, users will again have to compile QEMU from source, which I don't want. If we add a new package for every single architecture to `pkgs/top-level/all-packages.nix`, so Hydra will build them, I fear that this would become a maintenance burden as new architectures need to be added manually.
