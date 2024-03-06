From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lua: conflation between path prefixes that envHook should add to LUA_PATH and relative paths that should be patched into LUA_PATH_DEFAULT
Date: Wed, 06 Mar 2024 19:28:39 +0000
Message-ID: <293832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293832
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`luaPackages.luaLib.luaPathList` (aka `lua*.LuaPathSearchPaths`) is used both by the lua setupHook to decide what prefixes to add to LUA_PATH, *and* embedded in LUA_PATH_DEFAULT. 

### Steps To Reproduce
`$ unset LUA_PATH; nix-shell -p lua5_3 --run "lua -e 'print(package.path)'"`

### Expected behavior
program prints `./?.lua;./?/init.lua` and exits

### Actual behavior
program prints `./share/lua/5.3/?.lua;./?.lua;./?/init.lua` and exits

### Additional context
also see #290721 which means that this printed path is doubly wrong for earlier lua versions.

this also affects LUA_CPATH

i believe this also has some weird implications for the lua setupHook

### Notify maintainers
@teto i know you're working on lua stuff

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
GitHub: https://github.com/NixOS/nixpkgs/issues/293832
