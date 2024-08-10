From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: luaPackages.dkjson
Date: Sat, 10 Aug 2024 19:28:43 +0000
Message-ID: <333761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333761
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build 'nixpkgs#luaPackages.dkjson'`

### Build log
```
warning: Ignoring the client-specified setting 'build-users-group', because it is a restricted setting and you are not a trusted user
warning: Ignoring the client-specified setting 'build-users-group', because it is a restricted setting and you are not a trusted user
error: hash mismatch in fixed-output derivation '/nix/store/llgvd8jasxp86mc6i0hmk5gr1xi6aynm-dkjson-2.8.tar.gz.drv':
         specified: sha256-CfpgoEECteMiqwa51Zt6oPKcChnHVCFfikHzoWT5SUs=
            got:    sha256-JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI=
error: 1 dependencies of derivation '/nix/store/cdqrbcqsw3ar4wgw79bgzrhgrccy8lz1-lua5.2-dkjson-2.8-1.drv' failed to build
```
### Additional context

The hash was changed in https://github.com/NixOS/nixpkgs/commit/4a4afe2d46de947fea2c9af9f660ef15b561eac9#diff-5907dc7a16a18d3c7ce0d98e89c9c340d2fd2686e20a1592371bb1bb11b3ba89R425. I'm still seeing the old hash here:
```
$ curl http://dkolf.de/dkjson-lua/dkjson-2.8.tar.gz | sha256sum
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 17442  100 17442    0     0  43125      0 --:--:-- --:--:-- --:--:-- 43173
24e8cd3beb91c1c861eb7bb3fbc9bd418bbff9ad4aa5d0471816258236a31532  -
$ nix hash to-base16 0js9z5ja3ws1i9gj2m673459rwm0gadxbf86mcif7d8286h61yh9 --type sha256 # new hash
09fa60a04102b5e322ab06b9d59b7aa0f29c0a19c754215f8a41f3a164f9494b
$ nix hash to-base16 sha256-JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI= # old hash
24e8cd3beb91c1c861eb7bb3fbc9bd418bbff9ad4aa5d0471816258236a31532
```
### Notify maintainers

@GaetanLepage

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Lix, like Nix) 2.90.0-pre20240710-4bbdb2f`
 - nixpkgs: `/nix/store/dxfjmv6mq4rndmbhc6fc5bpw92avbjxk-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333761
