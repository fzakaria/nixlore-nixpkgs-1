From: "0david0mp" <0david0mp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Alias render-markdown is still in vim-plugins
Date: Fri, 27 Sep 2024 17:01:02 +0000
Message-ID: <344918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344918
X-GitHub-Login: 0david0mp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When building [vimPlugins.render-markdown](https://github.com/MeanderingProgrammer/render-markdown.nvim) an error apears:
```
error: Alias render-markdown is still in vim-plugins
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. just execute the command `nix build nixpkgs#vimPlugins.render-markdown`

### Expected behavior
the package been built succesfully

### Screenshots
### Additional context
`--show-trace` output:
```
❯ nix build nixpkgs#vimPlugins.render-markdown --show-trace
error:
       … while calling anonymous lambda

         at /nix/store/p2hby44a0qzrnd1vxcpcgfav6160rmcv-source/pkgs/applications/editors/vim/plugins/aliases.nix:28:22:

           27|   mapAliases = aliases:
           28|     lib.mapAttrs (n: alias: removeDistribute
             |                      ^
           29|                              (removeRecurseForDerivations

       … from call site

         at /nix/store/p2hby44a0qzrnd1vxcpcgfav6160rmcv-source/pkgs/applications/editors/vim/plugins/aliases.nix:28:29:

           27|   mapAliases = aliases:
           28|     lib.mapAttrs (n: alias: removeDistribute
             |                             ^
           29|                              (removeRecurseForDerivations

       … while calling 'removeDistribute'

         at /nix/store/p2hby44a0qzrnd1vxcpcgfav6160rmcv-source/pkgs/applications/editors/vim/plugins/aliases.nix:16:22:

           15|   # sets from building on Hydra.
           16|   removeDistribute = alias:
             |                      ^
           17|     if lib.isDerivation alias then

       … from call site

         at /nix/store/p2hby44a0qzrnd1vxcpcgfav6160rmcv-source/pkgs/applications/editors/vim/plugins/aliases.nix:17:8:

           16|   removeDistribute = alias:
           17|     if lib.isDerivation alias then
             |        ^
           18|       lib.dontDistribute alias

       … while calling 'isDerivation'

         at /nix/store/p2hby44a0qzrnd1vxcpcgfav6160rmcv-source/lib/attrsets.nix:1283:5:

         1282|   isDerivation =
         1283|     value: value.type or null == "derivation";
             |     ^
         1284|

       … from call site

         at /nix/store/p2hby44a0qzrnd1vxcpcgfav6160rmcv-source/pkgs/applications/editors/vim/plugins/aliases.nix:29:31:

           28|     lib.mapAttrs (n: alias: removeDistribute
           29|                              (removeRecurseForDerivations
             |                               ^
           30|                               (checkInPkgs n alias)))

       … while calling 'removeRecurseForDerivations'

         at /nix/store/p2hby44a0qzrnd1vxcpcgfav6160rmcv-source/pkgs/applications/editors/vim/plugins/aliases.nix:9:33:

            8|   # set to appear while listing all the packages available.
            9|   removeRecurseForDerivations = alias:
             |                                 ^
           10|     if alias.recurseForDerivations or false then

       … from call site

         at /nix/store/p2hby44a0qzrnd1vxcpcgfav6160rmcv-source/pkgs/applications/editors/vim/plugins/aliases.nix:30:32:

           29|                              (removeRecurseForDerivations
           30|                               (checkInPkgs n alias)))
             |                                ^
           31|                      aliases;

       … while calling 'checkInPkgs'

         at /nix/store/p2hby44a0qzrnd1vxcpcgfav6160rmcv-source/pkgs/applications/editors/vim/plugins/aliases.nix:23:20:

           22|   # all-packages.nix.
           23|   checkInPkgs = n: alias: if builtins.hasAttr n prev
             |                    ^
           24|                           then throw "Alias ${n} is still in vim-plugins"

       error: Alias render-markdown is still in vim-plugins
```

### Notify maintainers

(no mantainers of this vim plugin)

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.11 (Vicuna), 24.11.20240923.30439d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - nixpkgs: `/nix/store/p2hby44a0qzrnd1vxcpcgfav6160rmcv-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344918
