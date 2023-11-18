From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gscan2pdf
Date: Sat, 18 Nov 2023 23:57:22 +0000
Message-ID: <268406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268406
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `gscan2pdf` (e.g. `nix-build -A gscan2pdf` on a current revision. I used 168ba6d83521c5cd6a8f3375950ec4f4c48ee29a)

### Build log

see https://hydra.nixos.org/build/241329132/nixlog/2

### Additional context

`gscan2pdf` times out on test `t/135_save_tiff_as_ps_with_space.t`

Upstream has no bug report concerning this test.

~~I am bisecting currently to figure out what caused the test to fail.~~

`git bisect --first-parent` returned:

```
# first bad commit: [a7a8f8253db3f32cc15baf527d36ef7171425eba] Merge #263535: staging-next 2023-10-26
```
#263535
The bisect on the actual commit will take a _long_ time, though..


### Notify maintainer

@pacien

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.62, NixOS, 23.11 (Tapir), 23.11.20231112.a49378b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, nixos-unstable"`
 - channels(wogan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268406
