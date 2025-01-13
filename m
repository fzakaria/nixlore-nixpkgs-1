From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vfkit 0.6.0 on x86_64-darwin
Date: Mon, 13 Jan 2025 23:02:11 +0000
Message-ID: <373493.c2588408648@nixpkgs.nixlore.dev>
In-Reply-To: <373493@nixpkgs.nixlore.dev>
References: <373493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373493#issuecomment-2588408648
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could [disable the failing test](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.section.md#skipping-tests-ssec-skip-go-tests) or just add `doCheck = false;` false to the package definition.

If you got a build, you can download i.e. a nixos image and run 

```
iso="$(pwd)/nixos-minimal-24.11.712512.3f0a8ac25fb6-aarch64-linux.iso"
vfkit \
    --bootloader "efi,variable-store=$(pwd)/efi-variable-store,create" \
    --device "usb-mass-storage,path=$iso,readonly" \
    --device virtio-net,nat \
    --device virtio-serial,stdio \
    --device virtio-rng \
    --device virtio-gpu,width=1920,height=1080 \
    --device virtio-input,pointing \
    --device virtio-input,keyboard \
    --gui


```

where `$iso` is the path of your iso file of course. If that opens a graphical window with a nixos vm, at least the basics of the vm should work.

The failing test hints at a problem with vfkits ignition integration specifically, but I personally donät use that so i don't have an example handy.
