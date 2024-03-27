From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run `immersed-vr`: `ps: error while loading shared libraries: libgpg-error.so.0: cannot open shared object file: No such file or directory`
Date: Wed, 27 Mar 2024 23:09:48 +0000
Message-ID: <299591.c2024131144@nixpkgs.nixlore.dev>
In-Reply-To: <299591@nixpkgs.nixlore.dev>
References: <299591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299591#issuecomment-2024131144
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this error under the `shell.nix`!!
```nix
with import (fetchTarball https://github.com/NixOS/nixpkgs/archive/1b27ca3fa7cfa0c50b0103eda76454efd343322e.tar.gz) {};
mkShell {
  packages = [
    immersed-vr
  ];
}
```

My result of `nix-info -m` is here...
```txt
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.20240322.56528ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
