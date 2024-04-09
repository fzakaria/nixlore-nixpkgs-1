From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immersed-vr from unstable fails to run
Date: Tue, 09 Apr 2024 12:11:53 +0000
Message-ID: <267408.c2045009591@nixpkgs.nixlore.dev>
In-Reply-To: <267408@nixpkgs.nixlore.dev>
References: <267408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267408#issuecomment-2045009591
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
# An errror version

with import (fetchTarball https://github.com/NixOS/nixpkgs/archive/1b27ca3fa7cfa0c50b0103eda76454efd343322e.tar.gz) { };
mkShell {
  packages = [
    immersed-vr
  ];
}
```
```nix
# A successful version

with import (fetchTarball https://github.com/haruki7049/nixpkgs/archive/c81c2414155adffb06d68b894f791dc243ecf2ae.tar.gz) { };
mkShell {
  packages = [
    immersed-vr
  ];
}
```

When `nix-shell` is run on these two versions, one fails and the other does not. But I can't find any code in the commits used by the two that could be the cause...

PS:
I just tried these two patterns and both failed with the same error. I wonder why they succeeded then....

Now Nix's environment is:
`nix-shell -p nix-info --run "nix-info -m"`
```txt
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.11 (Vicuna), 24.11.20240827.a6292e3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/h1v7aq3k9wy0i5l53cirm7kka7fsipji-source`
```
