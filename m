From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Sun, 16 Feb 2025 11:29:38 +0000
Message-ID: <381224.c2661387275@nixpkgs.nixlore.dev>
In-Reply-To: <381224@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#issuecomment-2661387275
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could not build this on `x86_64` as the `deb-closure.nix` file currently only lists `arm64` packages. And as I do not have an arm64 system with virtualisation capabilities I did not test that either.

```
starting stage 2 (/nix/store/2320kcbfc691fd8mrhb3fh62c7swqswh-vm-run-stage2)
/nix/store/wr2g12zjwngip349s7ryiaz67j58zlfl-stdenv-linux/setup: line 1199: /usr/bin/install: cannot execute binary file: Exec format error
/nix/store/wr2g12zjwngip349s7ryiaz67j58zlfl-stdenv-linux/setup: line 1199: /usr/bin/install: cannot execute binary file: Exec format error
Running phase: patchPhase
/nix/store/wr2g12zjwngip349s7ryiaz67j58zlfl-stdenv-linux/setup: line 1199: /usr/bin/install: cannot execute binary file: Exec format error
/nix/store/wr2g12zjwngip349s7ryiaz67j58zlfl-stdenv-linux/setup: line 1763: /usr/bin/date: cannot execute binary file: Exec format error
[    5.669721] request_module: modprobe binfmt-464c cannot be processed, kmod busy with 50 threads for more than 5 seconds now
[    5.852925] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00007e00

```

I also think you need to keep the Hydra opt out, otherwise we will get the "output limit exceeded" error. Even though the appliance is a 4GB ext2 sparse file hydra will still complain. **But** since it would be quite annoying to always build the appliance locally, one way to fix this would be to try to convert the 4GB raw to a qcow2 image. (_libguestfs can read raw and qcow2 but on its own always creates raw_)

If we do this, I would also like to keep the existing `libguestfs-appliance` as is (maybe rename the existing pkg to `libguestfs-appliance-fedora-bin` and name the new one `libguestfs-appliance-debian`. I am ok with changing `libguestfs-with-appliance` to use the debian one, as that would improve the situation for arm64.

But first I need a version that works on `x86_64` that I can test.
