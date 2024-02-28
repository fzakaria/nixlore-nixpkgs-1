From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: luaPackages.lua-resty-openidc
Date: Wed, 28 Feb 2024 04:11:41 +0000
Message-ID: <291995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291995
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. build `pkgs.lua.pkgs.lua-resty-openidc`, alternatively with any of the other Lua package sets like `luajit.pkgs` or `openresty_luajit.pkgs`
- I reproduced with exactly: `nix build 'github:NixOS/nixpkgs/master#pkgs.luajit.pkgs.lua-resty-openidc'`, and also with current `nixpkgs-unstable`

### Build log
```
structuredAttrs is enabled
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/h767acipc0afx3079f3xjjg87051kh61-lua-resty-openidc-5a7b9e2
source root is lua-resty-openidc-5a7b9e2
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
Missing dependencies for lua-resty-openidc 1.7.6-3:
   lua-resty-session >= 2.8, <= 3.10 (not installed)

lua-resty-openidc 1.7.6-3 depends on lua >= 5.1 (5.1-1 provided by VM)
lua-resty-openidc 1.7.6-3 depends on lua-resty-http >= 0.08 (0.17.1-0 installed)
lua-resty-openidc 1.7.6-3 depends on lua-resty-session >= 2.8, <= 3.10 (not installed)
Warning: Failed searching manifest: Failed downloading https://luarocks.org/manifest-5.1 - no downloader tool available, please install wget or curl in your system
Warning: Failed searching manifest: Failed downloading https://raw.githubusercontent.com/rocks-moonscript-org/moonrocks-mirror/master/manifest-5.1 - no downloader tool available, please install wget or curl in your system
Warning: Failed searching manifest: Failed downloading https://luafr.org/luarocks/manifest-5.1 - no downloader tool available, please install wget or curl in your system

Error: Could not satisfy dependency lua-resty-session >= 2.8, <= 3.10: No results matching query were found for Lua 5.1.
```
### Additional context

lua-resty-session's README mentions
> Note: Version 4.0.0 was a rewrite of this library with a lot of lessons learned during the years. If you still use older version, please refer [old documentation](https://github.com/bungle/lua-resty-session/tree/v3.10).

lua-resty-openidc requires <= 3.10, and given that v4 was a major breaking change, would it make sense to maintain a `lua.pkgs.lua-resty-session_3` or similar? I can PR this if that's acceptable.

### Notify maintainers

@teto

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.76, NixOS, 24.05 (Uakari), 24.05.20240221.0e74ca9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/gzf4zwcakda1nykn6h0avh45xhjhvsz4-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291995
