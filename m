From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luaPackages.lgi: fail to dlopen cairo
Date: Mon, 02 Jun 2025 03:11:27 +0000
Message-ID: <413112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413112
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

This is happening on Darwin only. Linux is fine.

If I understand the derivation correctly, there's a patch applied to `lgi` that forces `typelib` loading of the `cairo` library through `ffi` first; this is done so that `dlopen` (triggered by `g_module_open`) is executed only when the library is already pre-loaded through `gobject-introspection`.

But evidently this is not happening on Darwin, and the library is loaded with `dlopen` (which fails).

### Steps to reproduce

On Darwin:

```
$ nix-shell -p lua53Packages.lgi gobject-introspection --command 'lua -e "local lgi = require \"lgi\".cairo"'
lua: ...-lua5.3-lgi-0.9.2-1/share/lua/5.3/lgi/override/cairo.lua:59: attempt to index a nil value (field '_module')
stack traceback:
	...-lua5.3-lgi-0.9.2-1/share/lua/5.3/lgi/override/cairo.lua:59: in main chunk
	[C]: in function 'require'
	...466v3-lua5.3-lgi-0.9.2-1/share/lua/5.3/lgi/namespace.lua:183: in function 'lgi.namespace.require'
	(...tail calls...)
	(command line):1: in main chunk
	[C]: in ?
$
```

On Linux:

```
$ nix-shell -p lua53Packages.lgi gobject-introspection --command 'lua -e "local lgi = require \"lgi\".cairo"'
$
```

Workaround:

```
nix-shell -p lua53Packages.lgi gobject-introspection --command 'DYLD_LIBRARY_PATH=/nix/store/bq3m86rj6c27lgzp3s9akw4j7hl8ypkz-cairo-1.18.2/lib lua test.lua'
```

### Expected behaviour

`require "lgi".cairo` works.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/69gs81mpggzz4a8hima3faml7vmkmkzj-source`
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413112
