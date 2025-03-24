From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: fix broken search suggestion in default config
Date: Mon, 24 Mar 2025 19:59:25 +0000
Message-ID: <378797.c2749254263@nixpkgs.nixlore.dev>
In-Reply-To: <378797@nixpkgs.nixlore.dev>
References: <378797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378797#issuecomment-2749254263
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to run the tests with

```
nix-build -j 4 -A nixosTests.installer
```
now, and that worked. Unsure if the issue before was invoking the .nix file directly of allowing too many jobs in parallel.
I guess it was too many jobs in parallel.

A few things still are still failing, but that seems unrelated:

> error: build of '/nix/store/11rdhlb9g3a8bjc2gmrr3qwc6ldn2v0w-vm-test-run-installer-switch-to-by-attr.drv', '/nix/store/6q797k1h11680pvs9hcgc8nya6wcidmh-vm-test-run-installer-zfs-root.drv', '/nix/store/qgig0qabm995mmvg57vz9843r2qjnb4a-vm-test-run-installer-switch-from-by-attr-to-flake.drv', '/nix/store/sp98zz0fc00d59nhknnc12blk08c3qnr-vm-test-run-installer-switch-to-flake.drv' failed

With the same settings the previous commit produces these failures:

> error: build of '/nix/store/22h49y3b45vyqx38mw67mpwjwl8ds99q-vm-test-run-installer-swraid.drv', '/nix/store/6gzzfg89z7v2gla9bss0pf4skc0g1mgq-vm-test-run-installer-switch-from-by-attr-to-flake.drv', '/nix/store/apq9n5i2fhk9r3bqahsvhbj278pxsxb7-vm-test-run-installer-switch-to-flake.drv', '/nix/store/dwm7dfnqaqaqp1hgzkzayr55fbr7xrfk-vm-test-run-installer-switch-to-by-attr.drv', '/nix/store/hj9130pdgbq0bc923zplpsynf4z74hqv-vm-test-run-installer-zfs-root.drv' failed
