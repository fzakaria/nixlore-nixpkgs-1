From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luaPackages.lua-resty-openssl can't load openssl
Date: Wed, 08 May 2024 09:14:47 +0000
Message-ID: <310052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310052
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`openssl` isn't being loaded:
```bash
$ lua
> a, err = require("resty.openssl")
> print(a.load_library())
false   unable to load crypto library
```

I am opening this in hopes of learning how I could have gone about fixing it myself, or have someone point me in the right direction, because after reading all the docs I could find and some of the source code for the Lua infrastructure, I don't get how one handles system dependencies, I have tried altering `LUA_CPATH`, I have tried doing an overwrite with a `postInstall` looking something like

```nix
postInstall = ''
    mkdir -p $out/lib/lua/5.1
    cp -r ${pkgs.openssl.out}/lib/* $out/lib/lua/5.1
'';
```
*Which put that library inside where `lua.luaCpath` points to*

And I have also tried doing `externalDeps = [ pkgs.openssl.out ]`.

None of these methods have worked. The only thing that works is using `LD_LIBRARY_PATH`. In that case:

```bash
$ lua
> a, err = require("resty.openssl")
> print(a.load_library())
crypto
```

### Notify maintainers

I couldn't find any maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 24.05 (Uakari), 24.05.20240423.572af61`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `""`
 - channels(mathiassven): `"home-manager"`
 - nixpkgs: `/nix/store/m5i890m2g4pnyflpn48d1dpzzmwp5q4p-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310052
