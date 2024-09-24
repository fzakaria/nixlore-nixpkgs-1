From: "pejaab" <pejaab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Alias render-markdown is still in vim-plugins
Date: Tue, 24 Sep 2024 20:33:05 +0000
Message-ID: <344302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344302
X-GitHub-Login: pejaab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Building the [render-markdown](https://github.com/MeanderingProgrammer/render-markdown.nvim/) nvim plugin currently results in an error.
```
error:
     
  … while evaluating the attribute 'value'
       
  at /nix/store/5n0kgjjm07z3gvz912i5gviig1qh4d4w-source/lib/modules.nix:821:9:

          820|     in warnDeprecation opt //
          821|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          822|         inherit (res.defsFinal') highestPrio;

       … while calling the 'addErrorContext' builtin

         at /nix/store/5n0kgjjm07z3gvz912i5gviig1qh4d4w-source/lib/modules.nix:821:17:

          820|     in warnDeprecation opt //
          821|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |                 ^
          822|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Alias render-markdown is still in vim-plugins
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix --extra-experimental-features "nix-command flakes" build nixpkgs#vimPlugins.render-markdown`

### Expected behavior
`render-markdown` builds

### Additional context
Under [NixOS Search](https://search.nixos.org/packages?channel=unstable&show=vimPlugins.render-markdown&from=0&size=50&sort=relevance&type=packages&query=render-markdown) it's called `render-markdown`, while in [generated.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/generated.nix) it's called `render-markdown-nvim`

### Notify maintainers

 Probably @GaetanLepage attempting to fix with 29a41744f6edef5dd8cc44132861e74134cc3272?

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344302
