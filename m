From: "Stephen-Seo" <Stephen-Seo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libarchive
Date: Sun, 29 Oct 2023 06:34:12 +0000
Message-ID: <264108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264108
X-GitHub-Login: Stephen-Seo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-shell -p libarchive --run 'echo success'`

### Build log

Gist with libarchive's test-suite.log and logs of the failing test:
https://gist.github.com/Stephen-Seo/07e2614e87515732d0b9be2d61e5a6b8

### Additional context

Using Nix packager in a Raspberry Pi 3. Although there is only 1 GB available in RAM, additional gigabytes of SWAP has been enabled, so running out of RAM shouldn't be a problem (but somehow is?).

See output of `nix-info -m` below for additional context.

### Notify maintainers

@natsukium

### Metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"armv7l-linux"`
 - host os: `Linux 6.1.21-v7+, Raspbian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264108
