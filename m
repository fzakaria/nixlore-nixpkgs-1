From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: load all neovim plugin dependencies during the checkPhase
Date: Thu, 31 Oct 2024 23:20:07 +0000
Message-ID: <352742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352742
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

the neovim wrapper now sees all lua transitive dependencies via this hook:
https://github.com/NixOS/nixpkgs/blob/7eee04bbcccf450adab2a88e386393677b558703/pkgs/applications/editors/neovim/wrapper.nix#L228
but this is not available/doesn't work during the checkPhase of a vim plugin. This limits our ability to check a vim plugin is correctly packaged (for neorg for instance).
We have a small hack to load all direct dependencies but it's not good enough
https://github.com/NixOS/nixpkgs/blob/7eee04bbcccf450adab2a88e386393677b558703/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh#L16

Sveral possible fixes:
1. We could reuse the logic that loads transitive deps from an intermediary packpath but that might create unwanted intermediary derivations. 
2. have each package save their propagated-build-inputs in the derivation  so we can call `_addToLuaPath ` on any plugin rather instead of just the packDir currently
3. Or we could put those transitive deps directly into LUA_PATH (which I avoided for the wrapper to allow for different lua interpreters)

@NixOS/neovim 

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352742
