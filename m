From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Sat, 21 Dec 2024 07:42:23 +0000
Message-ID: <359365.c2558037803@nixpkgs.nixlore.dev>
In-Reply-To: <359365@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#issuecomment-2558037803
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Trying to build the latest image after a pull for the last commits in the test flake, I'm encountering these errors at the moment (not sure what is the root cause, as I have enough memory and space) : 
> 
> ```nix
> 
> error while reading directory /build/root/etc: Cannot allocate memory
> 
> error while reading directory /build/root: Cannot allocate memory
> 
> error while reading directory /build/root/nix/var/nix/gcroots/per-user: Cannot allocate memory
> 
> error while reading directory /build/root/nix/var/nix/gcroots/auto: Cannot allocate memory
> 
> error while reading directory /build/root/nix/var/nix/gcroots: Cannot allocate memory
> 
> error while reading directory /build/root/nix/var/nix/temproots: Cannot allocate memory
> 
> error while reading directory /build/root/nix/var/nix/db: Cannot allocate memory
> 
> error while reading directory /build/root/nix/var/nix/profiles/per-user/root: Cannot allocate memory
> 
> error while reading directory /build/root/nix/var/nix/profiles/per-user: Cannot allocate memory
> 
> error while reading directory /build/root/nix/var/nix/profiles: Cannot allocate memory
> 
> error while reading directory /build/root/nix/var/nix: Cannot allocate memory
> 
> error while reading directory /build/root/nix/var: Cannot allocate memory
> 
> ...
> 
> error: builder for '/nix/store/r7rny8wplk7sla4jhm9j2kl1cv6f8rhn-azure-image.drv' failed with exit code 1;
> 
>        last 25 log lines:
> 
>        > error while reading directory /build/root/nix/store/px6akw851gkq4101y5m9vv0x7zd2f2v4-unit-container-.service: Cannot allocate memory
> 
>        > error while reading directory /build/root/nix/store/g9sk34viln219wbj9imrpbywsq5md0cw-python3.12-msgpack-1.1.0/lib/python3.12/site-packages/msgpack-1.1.0.dist-info: Cannot allocate memory
> 
>        > error while reading directory /build/root/nix/store/g9sk34viln219wbj9imrpbywsq5md0cw-python3.12-msgpack-1.1.0/lib/python3.12/site-packages/msgpack/__pycache__: Cannot allocate memory
> 
>        > error while reading directory /build/root/nix/store/g9sk34viln219wbj9imrpbywsq5md0cw-python3.12-msgpack-1.1.0/lib/python3.12/site-packages/msgpack: Cannot allocate memory
> 
>        > error while reading directory /build/root/nix/store/g9sk34viln219wbj9imrpbywsq5md0cw-python3.12-msgpack-1.1.0/lib/python3.12/site-packages: Cannot allocate memory
> 
>        > error while reading directory /build/root/nix/store/g9sk34viln219wbj9imrpbywsq5md0cw-python3.12-msgpack-1.1.0/lib/python3.12: Cannot allocate memory
> 
>        > error while reading directory /build/root/nix/store/g9sk34viln219wbj9imrpbywsq5md0cw-python3.12-msgpack-1.1.0/lib: Cannot allocate memory
> 
>        > error while reading directory /build/root/nix/store/g9sk34viln219wbj9imrpbywsq5md0cw-python3.12-msgpack-1.1.0/nix-support: Cannot allocate memory
> 
>        > error while reading directory /build/root/nix/store/g9sk34viln219wbj9imrpbywsq5md0cw-python3.12-msgpack-1.1.0: Cannot allocate memory
> 
>        > error while reading directory /build/root/nix/store/c0xl18ds7cf12aywlhfbm7j013k38xmk-unit-script-nixos-activation-start/bin: Cannot allocate memory
> 
>        > error while reading directory /build/root/nix/store/c0xl18ds7cf12aywlhfbm7j013k38xmk-unit-script-nixos-activation-start: Cannot allocate memory
> 
>        > error while reading directory /build/root/nix/store: Cannot allocate memory
> 
>        > error while reading directory /build/root/nix: Cannot allocate memory
> 
>        > error while reading directory /build/root: Cannot allocate memory
> 
>        > error while reading directory /build/root/root/.nix-defexpr: Cannot allocate memory
> 
>        > error while reading directory /build/root/root: Cannot allocate memory
> 
>        > error while reading directory /build/root: Cannot allocate memory
> 
>        > [   83.174364] reboot: Restarting system
> 
>        > thread 'main' panicked at src/main.rs:829:54:
> 
>        > called `Result::unwrap()` on an `Err` value: InitSeccompContext
> 
>        > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> 
>        > thread 'main' panicked at src/main.rs:829:54:
> 
>        > called `Result::unwrap()` on an `Err` value: InitSeccompContext
> 
>        > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> 
>        > qemu-system-aarch64: -chardev socket,id=store,path=virtio-store.sock: Failed to connect to 'virtio-store.sock': No such file or directory
> 
> ```
> 
> 
> 
> `x64` still works, I see that on GitHub Actions in the test flake, you're encountering a similar failure at the moment

This start to happen after rebasing with latest nixpkgs master, and seems to only happen when generating image with QEMU emulation. It does not happen when building on native aarch64 hardware (tested with NixOS in Parallels VM on my M2 Max MBP, and on Garnix.io: https://garnix.io/build/Q9PKxmbB which has native arm64 support referring https://github.com/garnix-io/issues/issues/12). 

I haven't figured out the root cause yet but the exception seem to happen in virtio-fsd (which is unrelated to this PR itself).

But to check whether it is an OOM issue, maybe try increasing `memSize` passed to make-disk-image.nix in azure-image.nix: https://github.com/NixOS/nixpkgs/blob/dba71e4c2d1958856173485b74e176cdf9f676c5/nixos/lib/make-disk-image.nix#L154. Currently this is kept as default (1024MiB). ~~I will try this myself later today and will consider exposing this option if it turns out to be the root cause.~~ (**UPDATE**: Doesn't look like OOM issue on my side)
