From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Swift target (x86_64-pc-linux-gnu) and compiled output (x86_64-unknown-linux-gnu) does not align
Date: Tue, 14 May 2024 05:40:21 +0000
Message-ID: <311565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311565
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Reposted from https://discourse.nixos.org/t/swift-target-x86-64-pc-linux-gnu-and-compiled-output-x86-64-unknown-linux-gnu-does-not-align/39393:

> When I run `swift --version`, I get:
>
> ```
> <unknown>:0: warning: glibc not found for 'x86_64-pc-linux-gnu'; C stdlib may be unavailable
> Swift version 5.8 (swift-5.8-RELEASE)
> Target: x86_64-pc-linux-gnu
> ```
>
> and when trying to compile my program, get:
>
> ```
> <unknown>:0: error: could not find module '_Concurrency' for target 'x86_64-pc-linux
> ```
### Steps To Reproduce
Steps to reproduce the behavior:
1.  Follow the [documentation](https://nixos.org/manual/nixpkgs/unstable/#swift) and run `nix-shell -p swift --run 'swiftc -' <<< 'print("Hello world!")'`
```
<unknown>:0: error: could not find module '_Concurrency' for target 'x86_64-pc-linux-gnu'; found: x86_64-unknown-linux-gnu, at: /nix/store/hfbzr5nzd2h90fs7ymbxvk505bcgynsi-swift-5.8-lib/lib/swift/linux/_Concurrency.swiftmodule
```
### Expected behavior
Swift builds an executable `./main`, which, when run, prints "Hello world!".

### Additional context
[Adding swift to `enviroment.systemPackages` in NixOS configuration](https://discourse.nixos.org/t/swift-target-x86-64-pc-linux-gnu-and-compiled-output-x86-64-unknown-linux-gnu-does-not-align/39393/2) seems to be a workaround.

### Notify maintainers

@dtzWill @trepetti @dduan @trundle @stephank

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[chuang@hawthorn:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240507.b211b39`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/f0ssy3p6898x9k880l23mhd0fl6rvrb2-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311565
