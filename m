From: "rcambrj" <rcambrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildInLinuxVM: switch from 9p to virtiofs
Date: Thu, 16 Jan 2025 20:23:31 +0000
Message-ID: <362081.c2596822330@nixpkgs.nixlore.dev>
In-Reply-To: <362081@nixpkgs.nixlore.dev>
References: <362081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362081#issuecomment-2596822330
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change seems to have introduced a failure when using `make-disk-image.nix` to build an `aarch64-linux` machine on the default Github runner (`x86_64-linux` with [`extra-platforms`](https://github.com/rcambrj/bicipi/blob/910835943f6e84c9fe47234826865c9a21120c21/.github/workflows/build.yml#L71)).

The [failure looks like this](https://github.com/rcambrj/bicipi/actions/runs/12816700084/job/35738261163):

```
nixos-disk-image> [    1.869078] EXT4-fs (vda2): mounted filesystem with ordered data mode. Opts: . Quota mode: disabled.
nixos-disk-image> [    9.515547] random: crng init done
nixos-disk-image> [   65.064390] reboot: Restarting system
nixos-disk-image> thread 'main' panicked at src/main.rs:829:54:
nixos-disk-image> called `Result::unwrap()` on an `Err` value: InitSeccompContext
nixos-disk-image> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
nixos-disk-image> thread 'main' panicked at src/main.rs:829:54:
nixos-disk-image> called `Result::unwrap()` on an `Err` value: InitSeccompContext
nixos-disk-image> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
nixos-disk-image> qemu-system-aarch64: -chardev socket,id=store,path=virtio-store.sock: Failed to connect to 'virtio-store.sock': No such file or directory
```

The same build succeeds on my `aarch64-darwin` (which is outsourcing the grunt work to the `aarch64-linux` [linux builder virtual machine](https://mynixos.com/nix-darwin/options/nix.linux-builder)).

Is there some new configuration I should be setting to accommodate `virtiofs`?
