From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {influxdb, influxdb2}: update to fix build on Rust 1.78
Date: Sun, 16 Jun 2024 10:56:41 +0000
Message-ID: <319969.c2171432155@nixpkgs.nixlore.dev>
In-Reply-To: <319969@nixpkgs.nixlore.dev>
References: <319969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319969#issuecomment-2171432155
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~As far as I can tell, it downloaded a bunch of required derivations from Hydra and then compiled `influxdb` and friends (maybe `go` itself?) using `binfmt` (because it's not set up for cross compilation? idk). I had to run it with `-j 0` to prevent it from trying to build `nixos-test-driver-influxdb2` on my local x86_64-linux machine and failing because it was using aarch64 Python, but after that it started running the tests on my server, inside QEMU (albeit veeeeeery slowly, taking 40 minutes to boot the VM. It's actually absurd how slow it is lol).~~

I suspect the slowdown was because I was double-emulating (once to run AArch64 on x86_64, and once to run an AArch64 VM for the tests). I don't know if only altering the test VM's architecture is possible right now (it doesn't seem like `pkgsCross.aarch64-multiplatform` or `--system aarch64-linux` do this).
