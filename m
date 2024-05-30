From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildLuarocksPackage: cannot build package that depends on luarocks
Date: Thu, 30 May 2024 22:14:38 +0000
Message-ID: <316009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316009
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

luarocks exists [as a luarocks package](https://luarocks.org/modules/hisham/luarocks) that other luarocks packages can depend on.
When trying to build a rockspec that depends on luarocks with `buildLuarocksPackage`, it fails.

```lua
-- rockspec dependencies
dependencies = {
  "lua >= 5.1",
  "luarocks",
}
```

```
       > Running phase: installPhase
       > Missing dependencies for testpackage scm-1:
       >    luarocks (not installed)
       >
       > testpackage scm-1 depends on lua >= 5.1 (5.1-1 provided by VM: success)
       > testpackage scm-1 depends on luarocks (not installed)
       > Warning: Failed searching manifest: Failed downloading https://luarocks.org/manifest-5.1 - no downloader tool available, 
please install wget or curl in your system
       >
       > Error: Could not satisfy dependency luarocks: No results matching query were found for Lua 5.1.
       For full logs, run 'nix log /nix/store/rnbmdmw05596619d3nsvzrwflqxh6gi6-lua5.1-testpackage-scm-1.drv'.
```

The `rocks_trees` entry in the generated luarocks config contains an entry for luarocks, but luarocks doesn't recognise it and tries to download the package instead.

### Steps To Reproduce

I have created a repository to reproduce it with: https://github.com/mrcjkb/nix-luarocks-repro

- Run `nix build .#testpackage`

A workaround is to use `luarocks-nix` to generate a `buildLuarocksPackage` expression for luarocks (`luarocks nix luarocks`),
and to add that package to the `testpackage`'s `propagatedBuildInputs` instead of the `luarocks` package from nixpkgs.

### Notify maintainers

@teto 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316009
