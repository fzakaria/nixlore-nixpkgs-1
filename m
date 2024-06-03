From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lua doesn't propagate its propagatedBuildInputs
Date: Mon, 03 Jun 2024 10:28:43 +0000
Message-ID: <316867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316867
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
while working on https://github.com/NixOS/nixpkgs/pull/315735/, `luafilesystem` was not accessible even though it's a propagatedBuildInput of penlight.
Looking at lua hooks, it's clear we dont care about propagated-build-inputs.

This might not be enough to solve neovim plugin dependency (I think neovim needs to be wrapped with LUA_PATH / LUA_CPATH) but it will make the issue more tractable (for this kind of problems e.g. https://github.com/NixOS/nixpkgs/issues/306367 )

### Steps To Reproduce

running this on the neotest branch
```
with import ./. {};
pkgs.mkShell {
  name = "test";
  buildInputs = with pkgs; [
    lua
    # lua.pkgs.penlight
    lua.pkgs.neotest
  ];
  shellHook = ''
    echo "LUA_PATH=''$LUA_PATH"
    '';
}
```
### Expected behavior
Pulling penlight should make luafilesystem available

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I am hoping to fix this week in staging.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316867
