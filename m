From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.gitsigns-nvim: missing `plugin` directory
Date: Thu, 15 May 2025 10:52:27 +0000
Message-ID: <407318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407318
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

An example of that is https://github.com/lewis6991/gitsigns.nvim: the repo has a subdir `plugin/`, where it allows the plugin to autoload without explicitly calling `setup()`, but, since in Nixpkgs it's generated from `luajitPackages`, `plugin/` is gone, only `lua/` remains and some stuff from the original Lua thing:
```console
$ tree result -L2
result
├── doc
│   ├── gitsigns.txt
│   └── tags
├── gitsigns.nvim-scm-1.rockspec
├── gitsigns.nvim-scm-1-unstable-scm-1-rocks
│   ├── gitsigns.nvim
│   └── manifest
├── lua
│   ├── gitsigns
│   └── gitsigns.lua
├── nix-support
│   └── propagated-build-inputs
└── rock_manifest
```

### Steps to reproduce

`nix build nixpkgs#vimPlugins.gitsigns-nvim`

### Expected behaviour

The resulting Neovim plugin should contain all original dirs

### Screenshots

_No response_

### Suggestions
Either don't generate vimPlugins from luaPackages, or make luaPackages contain all Neovim-related (and other, if possible, like AwesomeWM or such) stuff.

### Additional context

_No response_

### System metadata

unrelated

### Notify maintainers

@khaneliman @GaetanLepage 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/407318
