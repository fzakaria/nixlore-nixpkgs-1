From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thelounge: undesirable dependency on nodejs-source
Date: Tue, 15 Apr 2025 08:10:26 +0000
Message-ID: <398794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398794
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The package `thelounge` has a runtime dependency on the nodejs source code. It looks like it is not required at runtime and is a rather large download. A grep through the package reveals where the references are. They should probably be removed at build time using `removeReferencesTo`:
```
$ rg nodejs-22.14.0-source
lib/node_modules/thelounge/node_modules/sqlite3/build/node_sqlite3.target.mk
40:     -I/nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source/include/node \
41:     -I/nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source/src \
42:     -I/nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source/deps/openssl/config \
43:     -I/nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source/deps/openssl/openssl/include \
44:     -I/nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source/deps/uv/include \
45:     -I/nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source/deps/zlib \
46:     -I/nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source/deps/v8/include \
84:     -I/nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source/include/node \
85:     -I/nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source/src \
86:     -I/nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source/deps/openssl/config \
87:     -I/nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source/deps/openssl/openssl/include \
88:     -I/nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source/deps/uv/include \
89:     -I/nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source/deps/zlib \
90:     -I/nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source/deps/v8/include \

lib/node_modules/thelounge/node_modules/sqlite3/build/config.gypi
449:    "nodedir": "/nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source",

lib/node_modules/thelounge/node_modules/sqlite3/build/Makefile
311:cmd_regen_makefile = cd $(srcdir); /build/source/node_modules/node-gyp/gyp/gyp_main.py -fmake --ignore-environment "-Dlibrary=shared_library" "-Dvisibility=default" "-Dnode_root_dir=/nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source" "-Dnode_gyp_dir=/build/source/node_modules/node-gyp" "-Dnode_lib_file=/nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source/$(Configuration)/node.lib" "-Dmodule_root_dir=/build/source/node_modules/sqlite3" "-Dnode_engine=v8" "--depth=." "-Goutput_dir=." "--generator-output=build" -I/build/source/node_modules/sqlite3/build/config.gypi -I/build/source/node_modules/node-gyp/addon.gypi -I/nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source/common.gypi "--toplevel-dir=." binding.gyp
312:Makefile: $(srcdir)/deps/common-sqlite.gypi $(srcdir)/binding.gyp $(srcdir)/../../../../nix/store/z5xl4dv0hxq5mzmwnjh401k3skp5syww-nodejs-22.14.0-source/common.gypi $(srcdir)/build/config.gypi $(srcdir)/../node-gyp/addon.gypi
```

### Steps to reproduce

Observe that `thelounge` depends on `node-22.14.0-source`

### Expected behaviour

There is no runtime dependency on the nodejs source code.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.20, NixOS, 25.05 (Warbler), 25.05.20250412.a931801`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/m12qmnx7p17xmaayx55wsf6kgfpkb32v-source`

### Notify maintainers

@winterqt
@RaitoBezarius 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/398794
