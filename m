From: "kilofox" <kilofox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: subversionClient on aarch64-darwin
Date: Sun, 29 Dec 2024 14:35:27 +0000
Message-ID: <369143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369143
X-GitHub-Login: kilofox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `subversionClient`

## Build log

Build Log
```
error: builder for '/nix/store/rp0i3wrcwj8j9f69nyd728mv9a074cg0-subversion-client-1.14.5.drv' failed with exit code 2;
       last 25 log lines:
       >       |                 ~~~~~~~~~~~~~~~~~~~~~~~~                                              ^
       > subversion/bindings/swig/python/svn_client.c:1258:1: note: 'SWIG_Python_AppendOutput' declared here
       >  1258 | SWIG_Python_AppendOutput(PyObject* result, PyObject* obj) {
       >       | ^                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > subversion/bindings/swig/python/svn_client.c:9168:78: error: too many arguments to function call, expected 2, have 3
       >  9168 |     resultobj = SWIG_Python_AppendOutput(resultobj, SWIG_From_long((*arg1)), 0);
       >       |                 ~~~~~~~~~~~~~~~~~~~~~~~~                                     ^
       > subversion/bindings/swig/python/svn_client.c:1258:1: note: 'SWIG_Python_AppendOutput' declared here
       >  1258 | SWIG_Python_AppendOutput(PyObject* result, PyObject* obj) {
       >       | ^                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > subversion/bindings/swig/python/svn_client.c:9171:116: error: too many arguments to function call, expected 2, have 3
       >  9171 |     resultobj = SWIG_Python_AppendOutput(resultobj, SWIG_NewPointerObj((void*)(arg1), SWIGTYPE_p_long, new_flags), 0);
       >       |                 ~~~~~~~~~~~~~~~~~~~~~~~~                                                                           ^
       > subversion/bindings/swig/python/svn_client.c:1258:1: note: 'SWIG_Python_AppendOutput' declared here
       >  1258 | SWIG_Python_AppendOutput(PyObject* result, PyObject* obj) {
       >       | ^                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > subversion/bindings/swig/python/svn_client.c:9315:78: error: too many arguments to function call, expected 2, have 3
       >  9315 |     resultobj = SWIG_Python_AppendOutput(resultobj, SWIG_From_long((*arg1)), 0);
       >       |                 ~~~~~~~~~~~~~~~~~~~~~~~~                                     ^
       > subversion/bindings/swig/python/svn_client.c:1258:1: note: 'SWIG_Python_AppendOutput' declared here
       >  1258 | SWIG_Python_AppendOutput(PyObject* result, PyObject* obj) {
       >       | ^                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > fatal error: too many errors emitted, stopping now [-ferror-limit=]
       > 5 warnings and 20 errors generated.
       > make: *** [build-outputs.mk:2607: subversion/bindings/swig/python/svn_client.lo] Fehler 1
       For full logs, run 'nix log /nix/store/rp0i3wrcwj8j9f69nyd728mv9a074cg0-subversion-client-1.14.5.drv'.
```
## Additional context

Build failure on Hydra: https://hydra.nixos.org/build/282891753

## Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixpkgs"`
 - channels(rocko): `"nixpkgs, home-manager"`
 - nixpkgs: `/nix/store/6zgbbqlr7nnfxpzkyj7fsl4fpg89jbw0-source`
```
## Notify maintainers

@lovek323

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369143
