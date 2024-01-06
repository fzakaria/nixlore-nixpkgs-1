From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu: add rutabaga-gfx-ffi support (aka wayland/vulkan forwarding)
Date: Sat, 06 Jan 2024 18:10:38 +0000
Message-ID: <275820.c1879772026@nixpkgs.nixlore.dev>
In-Reply-To: <275820@nixpkgs.nixlore.dev>
References: <275820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275820#issuecomment-1879772026
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this, and indeed it doesn't work for me without the patches, but the version I had before this PR was opened, that used the release versions of rutabaga, gfxstream, and aemu, does work without patches.  So I've put it up as #279205, and I'd like to suggest we go with that for now, and that way we don't need to wait for upstream to respond.

To reproduce what worked for me, run this under Sway on x86_64-linux:

```sh
git clone https://spectrum-os.org/git/spectrum -b 7b8fcbafe92fd68b208373fae342c8ffe00aa5e0
cd spectrum/img/app
nix-shell --arg run ../../vm/app/foot.nix --run 'make run VMM=qemu QEMU_SYSTEM="$(nix-build -A qemu_kvm https://github.com/NixOS/nixpkgs/tarball/pull/279205/head)/bin/qemu-kvm -device virtio-gpu-rutabaga-pci,cross-domain=on,gfxstream-vulkan=on,hostmem=8G"'
```
