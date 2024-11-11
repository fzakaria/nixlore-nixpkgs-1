From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zig
Date: Mon, 11 Nov 2024 08:33:09 +0000
Message-ID: <353702.c2467532074@nixpkgs.nixlore.dev>
In-Reply-To: <353702@nixpkgs.nixlore.dev>
References: <353702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353702#issuecomment-2467532074
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I am encountered an error with `zig_0_13`. I note the steps to reproduce.

---

### Steps to reproduce

1. Build below nix expression:
```nix
# FileName: default.nix
{
  pkgs ? import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/3d7216f0da3265e6fc25eb78745111632df5e906.tar.gz") { },
}:

pkgs.zig_0_13
```

### `nix-shell -p nix-info --run "nix-info -m"`

```txt
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/63lvc59rjz075kb1f11xww2x2xqpw1pn-source`
```

---

### Error log

https://gist.github.com/haruki7049/c36b10b7d94b49bb1e7012e4a2cae36b
