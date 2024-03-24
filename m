From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?rustup_error_:_rustc_:_=E2=80=9Ccannot_execute:_required_file_n?= =?utf-8?q?ot_found=E2=80=9D=3F?=
Date: Sun, 24 Mar 2024 16:13:14 +0000
Message-ID: <298671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298671
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I installed https://search.nixos.org/packages#?channel=23.11&show=rustup&from=0&size=50&sort=relevance&type=packages&query=rustup
like 
```
environment.systemPackages = [
    pkgs.rustup
  ];
```
and when I launch command to know version of rustc and cargo, I get the same error : “cannot execute: required file not found”

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install rustup as systemPackages
2. launch `cargo --version` or `rustc --version`
3. get the following result : 
```
$ cargo --version
bash: /home/thatoo/.cargo/bin/cargo : cannot execute: required file not found
$ rustc --version
bash: /home/thatoo/.cargo/bin/rustc : cannot execute: required file not found
```

### Expected behavior
Get an answer to these command like : 
rustc x.y.z (abcabcabc yyyy-mm-dd)
cargo x.y.z (abcabcabc yyyy-mm-dd)

### Notify maintainers
@Mic92 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.5541.56528ee42526`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298671
