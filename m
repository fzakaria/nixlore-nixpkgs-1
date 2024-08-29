From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libuv
Date: Thu, 29 Aug 2024 06:11:37 +0000
Message-ID: <338114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338114
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. Enable compiler flags for Ivy Bridge in configuration.nix:
```nix
{
  nix.settings.system-features = ["gccarch-ivybridge"];
  nixpkgs.hostPlatform = {
    gcc.arch = "ivybridge";
    gcc.tune = "ivybridge";
    system = "x86_64-linux";
  };
}
```
2. Run `nixos-rebuild switch -L`
3. Most important utilities (Bash, GCC, et. al.) build just fine, but compilation fails due to a failing test with libuv 1.48

### Build log

- https://gist.github.com/j0hax/5590c8b76fb46a62fec44f76a5769ac4

### Additional context

I am building my system configuration from a flake. _Not_ using architecture optimizations results in my system building just fine from binary caches. I have also tried:
- setting `TMPDIR=/var/tmp`
- Using `--max-jobs 1`

### Notify maintainers

_No maintainers listed!_

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[root@kirby:/etc/nixos]# nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.01 MiB download, 0.06 MiB unpacked):
  /nix/store/hix7sl0wxajb5aq14afjdvzc3w0i8b14-stdenv-linux
copying path '/nix/store/hix7sl0wxajb5aq14afjdvzc3w0i8b14-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.6, NixOS, 24.11 (Vicuna), 24.11.20240827.a6292e3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/h1v7aq3k9wy0i5l53cirm7kka7fsipji-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338114
