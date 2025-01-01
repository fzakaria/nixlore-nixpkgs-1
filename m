From: "bencef" <bencef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ocamlPackages.posixat
Date: Wed, 01 Jan 2025 15:51:17 +0000
Message-ID: <369987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369987
X-GitHub-Login: bencef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. create a shell that has ocaml, findlib and posixat
2. try to `#require` posixat
3. require fails with undefined symbol in shared object

## Build log

Build Log
```sh
$ nix-shell --pure -p 'with ocaml-ng.ocamlPackages_5_1; [findlib posixat ocaml]'

$ ocaml -I ${OCAMLPATH%%:*}
OCaml version 5.1.1
Enter #help;; for help.

# #use "topfind";;
- : unit = ()
Findlib has been successfully loaded. Additional directives:
  #require "package";;      to load a package
  #list;;                   to list the available packages
  #camlp4o;;                to load camlp4 (standard syntax)
  #camlp4r;;                to load camlp4 (revised syntax)
  #predicates "p,q,...";;   to set these predicates
  Topfind.reset();;         to force that packages will be reloaded
  #thread;;                 to enable threads

- : unit = ()
# #require "posixat";;
/nix/store/l1mp7q1y979wsbs8nx68a60n1pglj35f-ocaml5.1.1-base-0.16.2/lib/ocaml/5.1.1/site-lib/base/base_internalhash_types: added to search path
/nix/store/l1mp7q1y979wsbs8nx68a60n1pglj35f-ocaml5.1.1-base-0.16.2/lib/ocaml/5.1.1/site-lib/base/base_internalhash_types/base_internalhash_types.cma: loaded
/nix/store/l1mp7q1y979wsbs8nx68a60n1pglj35f-ocaml5.1.1-base-0.16.2/lib/ocaml/5.1.1/site-lib/base/caml: added to search path
/nix/store/l1mp7q1y979wsbs8nx68a60n1pglj35f-ocaml5.1.1-base-0.16.2/lib/ocaml/5.1.1/site-lib/base/caml/caml.cma: loaded
/nix/store/l1mp7q1y979wsbs8nx68a60n1pglj35f-ocaml5.1.1-base-0.16.2/lib/ocaml/5.1.1/site-lib/base/shadow_stdlib: added to search path
/nix/store/l1mp7q1y979wsbs8nx68a60n1pglj35f-ocaml5.1.1-base-0.16.2/lib/ocaml/5.1.1/site-lib/base/shadow_stdlib/shadow_stdlib.cma: loaded
/nix/store/bsmalpd5r7m6gghd038i7xjr8d8sxpx5-ocaml5.1.1-sexplib0-0.16.0/lib/ocaml/5.1.1/site-lib/sexplib0: added to search path
/nix/store/bsmalpd5r7m6gghd038i7xjr8d8sxpx5-ocaml5.1.1-sexplib0-0.16.0/lib/ocaml/5.1.1/site-lib/sexplib0/sexplib0.cma: loaded
/nix/store/l1mp7q1y979wsbs8nx68a60n1pglj35f-ocaml5.1.1-base-0.16.2/lib/ocaml/5.1.1/site-lib/base: added to search path
/nix/store/l1mp7q1y979wsbs8nx68a60n1pglj35f-ocaml5.1.1-base-0.16.2/lib/ocaml/5.1.1/site-lib/base/base.cma: loaded
/nix/store/95zr08kq2k3ywiyjc8xlsb9hiwipwfw3-ocaml5.1.1-ppx_sexp_conv-0.16.0/lib/ocaml/5.1.1/site-lib/ppx_sexp_conv/runtime-lib: added to search path
/nix/store/95zr08kq2k3ywiyjc8xlsb9hiwipwfw3-ocaml5.1.1-ppx_sexp_conv-0.16.0/lib/ocaml/5.1.1/site-lib/ppx_sexp_conv/runtime-lib/ppx_sexp_conv_lib.cma: loaded
/nix/store/m5ka8anq106ama40j1hv72sfva8j90f1-ocaml-5.1.1/lib/ocaml/unix: added to search path
/nix/store/m5ka8anq106ama40j1hv72sfva8j90f1-ocaml-5.1.1/lib/ocaml/unix/unix.cma: loaded
/nix/store/w4xly6j5dmy2gdmsn3pcmfxagfp78fpi-ocaml5.1.1-posixat-0.16.0/lib/ocaml/5.1.1/site-lib/posixat: added to search path
/nix/store/w4xly6j5dmy2gdmsn3pcmfxagfp78fpi-ocaml5.1.1-posixat-0.16.0/lib/ocaml/5.1.1/site-lib/posixat/posixat.cma: loaded
Cannot load required shared library dllposixat_stubs.
Reason: /nix/store/w4xly6j5dmy2gdmsn3pcmfxagfp78fpi-ocaml5.1.1-posixat-0.16.0/lib/ocaml/5.1.1/site-lib/stublibs/dllposixat_stubs.so: /nix/store/w4xly6j5dmy2gdmsn3pcmfxagfp78fpi-ocaml5.1.1-posixat-0.16.0/lib/ocaml/5.1.1/site-lib/stublibs/dllposixat_stubs.so: undefined symbol: cst_to_constr.
# 
```
## Additional context

The package builds but it is unusable

## Metadata
```sh
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.61, NixOS, 24.05 (Uakari), 24.05.6668.e8c38b73aeb2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"musnix, nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify maintainers

Not sure who to tag.  Maybe @vbgl ?

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369987
