From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: delta
Date: Fri, 16 Aug 2024 17:51:37 +0000
Message-ID: <335167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335167
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix build github:nixos/nixpkgs/nixpkgs-unstable#delta

### Build log
```
https://gist.github.com/mayersj1/157755a0c80cf4c1f5933339c34e71c8
```
### Additional context

Output from above nix build command:
```
error: builder for '/nix/store/mqd10vdfw7hzgb85n80kpndxf99qpj9x-delta-0.17.0.drv' failed with exit code 101;
       last 25 log lines:
       >    Compiling onig_sys v69.8.1
       >    Compiling log v0.4.20
       >    Compiling safemem v0.3.3
       >    Compiling time-core v0.1.2
       >    Compiling time v0.3.31
       >    Compiling line-wrap v0.1.1
       > error[E0282]: type annotations needed for `Box<_>`
       >   --> /private/tmp/nix-build-delta-0.17.0.drv-0/delta-0.17.0-vendor.tar.gz/time/src/format_description/parse/mod.rs:83:9
       >    |
       > 83 |     let items = format_items
       >    |         ^^^^^
       > ...
       > 86 |     Ok(items.into())
       >    |              ---- type must be known at this point
       >    |
       > help: consider giving `items` an explicit type, where the placeholders `_` are specified
       >    |
       > 83 |     let items: Box<_> = format_items
       >    |              ++++++++
       >
       >    Compiling libgit2-sys v0.16.2+1.7.2
       >    Compiling miniz_oxide v0.7.1
       > For more information about this error, try `rustc --explain E0282`.
       > error: could not compile `time` (lib) due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/mqd10vdfw7hzgb85n80kpndxf99qpj9x-delta-0.17.0.drv'.
```
### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
these 3 paths will be fetched (1.03 MiB download, 8.14 MiB unpacked):
  /nix/store/06pkgcwpf8q94fvwb21mpkhm5qwpqswy-DarwinTools-1
  /nix/store/y5vj5wg6qb0fgiachlfc4ghnj6h7zkpr-bash-interactive-5.2p32
  /nix/store/rmf7c1pczsq36sl4sh4b5b8qg3cv9097-nix-info
copying path '/nix/store/06pkgcwpf8q94fvwb21mpkhm5qwpqswy-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/y5vj5wg6qb0fgiachlfc4ghnj6h7zkpr-bash-interactive-5.2p32' from 'https://cache.nixos.org'...
copying path '/nix/store/rmf7c1pczsq36sl4sh4b5b8qg3cv9097-nix-info' from 'https://cache.nixos.org'...
install: skipping file '/dev/fd/63', as it was replaced while being copied
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.23.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/pwwns4fq736wqpmf5xfsxds4kh4f580w-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335167
