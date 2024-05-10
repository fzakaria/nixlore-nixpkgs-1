From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ydotool: refactor ; nixos/ydotool: init module & nixosTest
Date: Fri, 10 May 2024 10:54:46 +0000
Message-ID: <303745.c2104400134@nixpkgs.nixlore.dev>
In-Reply-To: <303745@nixpkgs.nixlore.dev>
References: <303745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303745#issuecomment-2104400134
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the `cage` test setup doesn't seem to work on aarch64-linux, confirmed on my hardware:
```
wayland: starting vm
mke2fs 1.47.0 (5-Feb-2023)
qemu-system-aarch64: Virtio VGA not available
[hangs indefinitely]
```

Seems to fail on this setting:
https://github.com/NixOS/nixpkgs/blob/01b405c59d6eba8ecd1b6d02b4558b6a2e8437ee/nixos/tests/common/wayland-cage.nix#L10-L12

You could try messing with overriding this setting in the test (I don't know why it's there, maybe it's not needed anymore?), or setting up `cage` without that module.
