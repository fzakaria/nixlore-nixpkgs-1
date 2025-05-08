From: "sysedwinistrator" <sysedwinistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 9.2.3 -> 10.0.0
Date: Thu, 08 May 2025 17:54:47 +0000
Message-ID: <402769.c2863837325@nixpkgs.nixlore.dev>
In-Reply-To: <402769@nixpkgs.nixlore.dev>
References: <402769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402769#issuecomment-2863837325
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The binaries seem to be working fine, at least I was able to run a headless NixOS VM using `qemu-system-aarch64`.

Note that for the new paravirtualized graphics support (see [changelog](https://wiki.qemu.org/ChangeLog/10.0)), only the `apple-gfx-pci` device is available, while the `apple-gfx-mmio` device is not.

The `apple-gfx-pci` device does show up when running `lscpi` in the NixOS guest, but I think there are no kernel and userspace drivers (yet, maybe the Asahi Linux drivers can help here).

For the `-mmio` variant (which is intended for arm64 guests, but that might only be a valid distinction for macOS guests), I tried adding `"--enable-pvg"` to the `configureFlags`, but that didn't make a difference.
