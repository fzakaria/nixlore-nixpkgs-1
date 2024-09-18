From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: waybar
Date: Wed, 18 Sep 2024 04:26:47 +0000
Message-ID: <342717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342717
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build waybar from nixpkgs

### Build log
fails realising the context of path `<...>/etc/xdg/waybar/style.css`

`/nix/store/isq9pykwvb2r569q5rkilhnc9ja29dyl-waybar-0.11.0+date=2024-09-16_9cfb1e3/etc/xdg/waybar/style.css`
```
waybar> building '/nix/store/lvama4mn02qm4y3lsrx2l592ldsr9nqy-waybar-0.11.0+date=2024-09-16_9cfb1e3.drv'
waybar> Running phase: unpackPhase
waybar> unpacking source archive /nix/store/z35x0vk74m9qd4mcvd7y5l5azwzggfjb-source
waybar> source root is source
waybar> /build/source /build
waybar> patching script interpreter paths in .
waybar> /build
waybar> Running phase: patchPhase
waybar> applying patch /nix/store/4dh7h9pnzxfa0l74116cz0x3ssnkpac7-fix-tray
waybar> patching file src/modules/sni/item.cpp
waybar> Reversed (or previously applied) patch detected!  Assume -R? [n] 
waybar> Apply anyway? [n] 
waybar> Skipping patch.
waybar> 5 out of 5 hunks ignored -- saving rejects to file src/modules/sni/item.cpp.rej
waybar> patching file subprojects/fmt.wrap
waybar> Reversed (or previously applied) patch detected!  Assume -R? [n] 
waybar> Apply anyway? [n] 
waybar> Skipping patch.
waybar> 1 out of 1 hunk ignored -- saving rejects to file subprojects/fmt.wrap.rej
error:
...
┏━ 1 Errors: 
 ⋮ 
┃        … while evaluating the option `home-manager.users.user.programs.waybar.style':
┃ 
┃        (10 duplicate frames omitted)
┃ 
┃        … while evaluating definitions from `/nix/store/0m6b3pl1f4qwp6a7pmvc4fpic8qbfdvd-source/flake.nix':
┃ 
┃        … from call site
┃          at /nix/store/0m6b3pl1f4qwp6a7pmvc4fpic8qbfdvd-source/lib/modules.nix:837:128:
┃           836|         defs' = concatMap (m:
┃           837|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
┃              |                                                                                                                                ^
┃           838|         ) defs;
┃ 
┃        … while calling 'dischargeProperties'
┃          at /nix/store/0m6b3pl1f4qwp6a7pmvc4fpic8qbfdvd-source/lib/modules.nix:908:25:
┃           907|   */
┃           908|   dischargeProperties = def:
┃              |                         ^
┃           909|     if def._type or "" == "merge" then
┃ 
┃        … while evaluating a branch condition
┃          at /nix/store/0m6b3pl1f4qwp6a7pmvc4fpic8qbfdvd-source/lib/modules.nix:909:5:
┃           908|   dischargeProperties = def:
┃           909|     if def._type or "" == "merge" then
┃              |     ^
┃           910|       concatMap dischargeProperties def.contents
┃ 
┃        … while evaluating the attribute 'value'
┃          at /nix/store/0m6b3pl1f4qwp6a7pmvc4fpic8qbfdvd-source/lib/modules.nix:619:53:
┃           618|                 (n: value:
┃           619|                   [{ inherit (module) file; inherit value; }]
┃              |                                                     ^
┃           620|                 )
┃ 
┃        … while calling the 'readFile' builtin
┃          at /nix/store/p2f0m89c93vk737fw4jhs677581vhnhj-source/home/common/programs/waybar.nix:9:7:
┃             8|   style = ''
┃             9|     ${builtins.readFile "${pkgs.waybar}/etc/xdg/waybar/style.css"}
┃              |       ^
┃            10|
┃ 
┃        … while realising the context of path '/nix/store/isq9pykwvb2r569q5rkilhnc9ja29dyl-waybar-0.11.0+date=2024-09-16_9cfb1e3/etc/xdg/waybar/style.css'
┃ 
┃        error: builder for '/nix/store/lvama4mn02qm4y3lsrx2l592ldsr9nqy-waybar-0.11.0+date=2024-09-16_9cfb1e3.drv' failed with exit code 1
┣━ Dependency Graph:
┃ ⏵ waybar-0.11.0+date=2024-09-16_9cfb1e3 (patchPhase)
┣━━━ Builds         
┗━ ∑ ⏵ 1 │ ✔ 0 │ ⏸ 0 │ ⚠ Exited with 1 errors reported by nix at 23:19:13 after 5s
```
### Additional context

I do have various differences between my nixpkgs and master but they are very close, `nixos-rebuild build --flake .` also fails while I have `flake.nix` set to `master` branch.

I think this is probably related to: #341520

### Notify maintainers

@GaetanLepage hey, sorry to bother you, I recently pulled master and am having some issues.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
osh-0.22.0$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.50, NixOS, 24.11 (Vicuna), 24.11.20240909.9f82045`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/jaqw76k581amcfpd164zd2vwzvvibm0n-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342717
