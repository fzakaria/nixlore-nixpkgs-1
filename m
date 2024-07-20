From: "willhansen" <willhansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing python dependency for `bashreadline` of `bcc`
Date: Sat, 20 Jul 2024 20:55:26 +0000
Message-ID: <328743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328743
X-GitHub-Login: willhansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Package: `nixpkgs#bcc`
command: `bashreadline`
result:
```bash
Traceback (most recent call last):
  File "/nix/store/gkrlrdcn1qil6qkw96x8f4n7whqvq7hi-bcc-0.30.0/share/bcc/tools/.bashreadline-wrapped", line 21, in <module>
    from elftools.elf.elffile import ELFFile
ModuleNotFoundError: No module named 'elftools'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `nixpkgs#bcc`
2. run `bashreadlline`

I was able to reproduce this in a fresh docker container (even if I don't expect it to fully work with bpf after the python stuff is sorted out)
```bash
docker run \
  --rm \
  -it \
  --workdir="/root" \
  nixos/nix \
  bash -c '
  mkdir -p ".config/nix" && \
  echo "experimental-features = nix-command flakes" > ".config/nix/nix.conf" && \
  nix profile install nixpkgs#bcc --impure && \
  bashreadline \
  '
```
### Expected behavior
No python error.

### Additional context

`nixpkgs#bcc` was installed via standalone home-manager, using unstable nixpkgs.  Main OS is Linux Mint.

Running the command `sudo $(which bashreadline)` results in the exact same error

### Notify maintainers

@ragnard
@Mic92
@thoughtpolice
@martinetd

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-113-generic, Linux Mint, 21.3 (Virginia), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328743
