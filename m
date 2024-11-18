From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] containerd: 1.7.23 -> 2.0.0
Date: Mon, 18 Nov 2024 08:42:19 +0000
Message-ID: <356618.r2441786884@nixpkgs.nixlore.dev>
In-Reply-To: <356618@nixpkgs.nixlore.dev>
References: <356618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356618#pullrequestreview-2441786884
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Are you sure that `btrfs-progs` in `buildInputs` is needed here?

Also it seems that (upcoming) runc 1.2 now can communicate to systemd via dbus, and because of that upstream made this change: https://github.com/containerd/containerd/commit/18e4ea9a6c5378a175e5090ca4052d0b2ff742df (landed in 2.0-rc1)
I think we need to do this too?

and... cross-compilation seems to be broken (and maybe native riscv64-linux too)

`aarch64-linux` -> `riscv64-linux` -> `riscv64-linux`
```
> Running phase: buildPhase
> build flags: SHELL=/nix/store/4vvkmiq95x6zzz82lcsbq8607x5v7aws-bash-5.2p37/bin/bash PREFIX=/nix/store/s6rwnryf14wzwc2yp8n9z4yn5akm223r-containerd-riscv64…
> + bin/ctr
> go build  -gcflags=-trimpath=/build/go/src -buildmode=pie  -o bin/ctr -ldflags '-X github.com/containerd/containerd/v2/version.Version=v2.0.0 -X github.c…
> -buildmode=pie requires external (cgo) linking, but cgo is not enabled
> make: *** [Makefile:264: bin/ctr] Error 1
For full logs, run 'nix log /nix/store/92fahvxcw4fqc6qgr3f1w9q8jqdri9j4-containerd-riscv64-unknown-linux-gnu-2.0.0.drv'.
```

Adding `CGO_ENABLED = 1;` will fix this error (but not manpages generation)

$out/bin/containerd-shim-runc-v2 remains nocgo, because crd's makefiles explicitly sets `CGO_ENABLED=0` for some cmds

Also that is strange why `CGO_ENABLED` is `0` on riscv64, but it is `1` on `x86_64-linux` — guesses, maybe not so

But
`aarch64-linux` -> `x86_64-linux` -> `x86_64-linux`
build fails with....

```
> Running phase: installPhase
> install flags: SHELL=/nix/store/4vvkmiq95x6zzz82lcsbq8607x5v7aws-bash-5.2p37/bin/bash PREFIX=/nix/store/xcjz29929cisqgy1vg1wwl56nspywyzc-containerd-x86_6…
> + install bin/ctr bin/containerd bin/containerd-stress bin/containerd-shim-runc-v2
> + install-doc
> + bin/gen-manpages
> go build  -gcflags=-trimpath=/build/go/src -buildmode=pie  -o bin/gen-manpages -ldflags '-X github.com/containerd/containerd/v2/version.Version=v2.0.0 -X…
> + man/ctr.8
> bin/gen-manpages ctr.8 man
> [qemu]: Could not open '/lib64/ld-linux-x86-64.so.2': No such file or directory
> make: *** [Makefile:293: man/ctr.8] Error 255
For full logs, run 'nix log /nix/store/gvysvl38jvway8h80gv39hrhzqj4jwvh-containerd-x86_64-unknown-linux-gnu-2.0.0.drv'.
```

BUT it builded the `ctr` cmd without `CGO_ENABLED=1` - what?

and yes, it tries to run a native binary when cross compiling (I'm using orbstack, qemu comes from it), and also it successfully builds after adding `CGO_ENABLED=1` - what?

so this is 100% not going to be built without binfmt_misc
I think this can be fixed in three ways:
- use emulatorFor if buildPlatform cannot execute hostPlatform
- compile `gen-manpages` with `GOOS`, `GOARCH` from `pkgsBuildBuild.go`
- disable manpages when cross compiling for a "local unexecutable" platform

It is even worse because orbstack also adds binfmt_misc for riscv64 and I can't disable it lol, so I can't fully test cross compilation right now
