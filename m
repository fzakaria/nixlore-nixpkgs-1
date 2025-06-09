From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fstar: fstar.lib not available anymore since NixOS 25.05 upgrade #321241
Date: Mon, 09 Jun 2025 13:13:14 +0000
Message-ID: <415308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415308
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I'm running into issue #321241 again. However, this time I made sure that I'm building using the same OCaml version as F* was built with.

### Steps to reproduce
```nix
$ cat ./default.nix
let
  pkgs = import <nixpkgs> {};
  # choose the ocaml version you want to use
  ocamlPackages = pkgs.ocaml-ng.ocamlPackages_4_14;
in
pkgs.mkShell {
  nativeBuildInputs = with ocamlPackages; [ ocaml findlib pkgs.fstar ];
}
```
```bash
$ nix-shell ./default.nix

[nix-shell:~/tmp/ocaml]$ ocamlfind list
bigarray            (version: [distributed with Ocaml])
bytes               (version: [distributed with OCaml 4.02 or above])
compiler-libs       (version: [distributed with Ocaml])
compiler-libs.bytecomp (version: [distributed with Ocaml])
compiler-libs.common (version: [distributed with Ocaml])
compiler-libs.native-toplevel (version: [distributed with Ocaml])
compiler-libs.optcomp (version: [distributed with Ocaml])
compiler-libs.toplevel (version: [distributed with Ocaml])
dynlink             (version: [distributed with Ocaml])
findlib             (version: 1.9.8)
findlib.dynload     (version: 1.9.8)
findlib.internal    (version: 1.9.8)
findlib.top         (version: 1.9.8)
ocamldoc            (version: [distributed with Ocaml])
stdlib              (version: [distributed with Ocaml])
str                 (version: [distributed with Ocaml])
threads             (version: [distributed with Ocaml])
threads.none        (version: [internal])
threads.posix       (version: [internal])
unix                (version: [distributed with Ocaml])
```
```bash
[nix-shell:~/tmp/ocaml]$ fstar.exe --version
F* 2025.03.25~dev
platform=Linux_x86_64
compiler=OCaml 4.14.2
date=unset
commit=unset
```
```bash
[nix-shell:~/tmp/ocaml]$ ocaml --version
The OCaml toplevel, version 4.14.2
```
### Expected behaviour

I expected `fstar.lib` to be listed in the output of `ocamlfind list`

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

According to [F*'s tutorial](https://fstar-lang.org/tutorial/proof-oriented-programming-in-fstar.pdf) section 10.2.2, it should be possible to build an F* program extracted to OCaml using ocamlbuild and ocamlfind as build tools.

### System metadata
```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.24, NixOS, 24.11 (Vicuna), 24.11.git.fcba5cc879a9`
```
The above reflects the OS I'm using. However, I'm using the 25.05 branch of nixpkgs when trying to build the extracted F* program.

### Notify maintainers

cc @numinit

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415308
