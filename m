From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gforthmi is nonfunctional inside of derivations
Date: Sun, 17 Mar 2024 23:27:40 +0000
Message-ID: <296782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296782
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when called as part of a build script, `gforthmi` is nonfunctional.
```
img-test> building '/nix/store/i9y0dcljsx9ihz2vc6zz19iq8lvzilp5-img-test.drv'
img-test>  code offset=208
img-test>    xt offset=176
img-test> label offset=144
img-test>            start      size        dp
img-test>     7FFFF74D6078    800000    1E1A68
img-test>     7FFFF74D1000      4000       318
img-test>     7FFFF72D0000    200000      6820
img-test>     7FFFF724F000     80000       6C8
img-test>     7FFFF722E000     20000        B8
img-test>     7FFFF7225000      8000        38
img-test>            start      size        dp
img-test>     7FFFF74D6238    800000    1E1A68
img-test>     7FFFF74D1000      4000       318
img-test>     7FFFF72D0000    200000      6820
img-test>     7FFFF724F000     80000       6C8
img-test>     7FFFF722E000     20000        B8
img-test>     7FFFF7225000      8000        38
img-test> /nix/store/cdhwk77yjm6ny1xj188gbc43iay7v5r1-gforth-0.7.9_20230518/share/gforth/0.7.9_20230518/comp-i.fs:167:44: failed assertion
img-test> in file included from *the terminal*:0:-4760399:
img-test> *the terminal*:-1:31: error: assertion failed
img-test> comp-image ./temp-image.fi1+5 >>>./temp-image.fi2+5<<< image.fi5 bye
img-test> Backtrace:
img-test> /nix/store/cdhwk77yjm6ny1xj188gbc43iay7v5r1-gforth-0.7.9_20230518/share/gforth/0.7.9_20230518/kernel/basics.fs:287:17:  0 $7FFFF74DD7F0 throw
img-test> /nix/store/cdhwk77yjm6ny1xj188gbc43iay7v5r1-gforth-0.7.9_20230518/share/gforth/0.7.9_20230518/assert.fs:32:14:  1 $7FFFF751ADB8 c(abort")
img-test> /nix/store/cdhwk77yjm6ny1xj188gbc43iay7v5r1-gforth-0.7.9_20230518/share/gforth/0.7.9_20230518/comp-i.fs:167:44:  2 $7FFFF75664C0 (end-assert)
img-test>                                          3 $1
img-test>                                          4 $6
img-test> /nix/store/cdhwk77yjm6ny1xj188gbc43iay7v5r1-gforth-0.7.9_20230518/share/gforth/0.7.9_20230518/comp-i.fs:176:5:  5 $7FFFF75666D0 check-sections
img-test> /nix/store/cdhwk77yjm6ny1xj188gbc43iay7v5r1-gforth-0.7.9_20230518/share/gforth/0.7.9_20230518/comp-i.fs:187:5:  6 $7FFFF7566968 prepare-sections
```
### Steps To Reproduce
Steps to reproduce the behavior:
`$ nix-build -E 'let inherit (import <nixpkgs> {}) runCommandLocal gforth; in runCommandLocal "img-test" { nativeBuildInputs = [ gforth ]; } "gforthmi image.fi"'`

### Expected behavior
image is created succefully

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
when called outside the nix-build sandbox gforthmi works fine.

additionally, the version of gforthmi from `gforth.passthru.bootForth` works in the trivial case, but fails with more complex inputs.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.4, NixOS, 23.11 (Tapir), 23.11.4315.c68a9fc85c2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(binarycat): `"stable-23.05, unstable"`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/home/binarycat/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296782
