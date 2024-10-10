From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixos-icons
Date: Thu, 10 Oct 2024 18:26:47 +0000
Message-ID: <347780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347780
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. use `nixos-unstable`
2. run `nix flake update`
3. run `nixos-rebuild switch` / `nh os switch` (both got same result)

### Build log
```
┏━ 1 Errors: 
┃ error: builder for '/nix/store/z91ybgfcwfb16z9qjaynw079yasj0vyy-source-patched.drv' failed with exit code 2;
┃        last 5 log lines:
┃        > Running phase: unpackPhase
┃        > unpacking source archive /nix/store/8gzig2c39hd1h1vf0rqvadw11vy3kxas-source
┃        > source root is source
┃        > Running phase: patchPhase
┃        > /nix/store/9ip31vbkgg0lp4rx042svlllv3945nxq-stdenv-linux/setup: eval: line 231: unexpected EOF while looking for matching `''
┃        For full logs, run 'nix log /nix/store/z91ybgfcwfb16z9qjaynw079yasj0vyy-source-patched.drv'.
┣━ Dependency Graph:
┃       ┌─ ⏸ unit-dbus.service waiting for 1 ⚠
┃       │  ┌─ ⏸ X-Restart-Triggers-polkit waiting for 1 ⚠
┃       ├─ ⏸ unit-polkit.service
┃    ┌─ ⏸ system-units
┃    │     ┌─ ⏸ X-Restart-Triggers-dbus waiting for 1 ⚠
┃    │  ┌─ ⏸ unit-dbus.service
┃    ├─ ⏸ user-units
┃    │        ┌─ ⚠ source-patched failed with exit code 2 after ⏱ 0s in patchPhase
┃    │     ┌─ ⏸ nixos-icons-0-unstable-2024-04-10
┃    │  ┌─ ⏸ system-path
┃    ├─ ⏸ dbus-1
┃ ┌─ ⏸ etc
┃ ⏸ nixos-system-s0mePC-nix-24.11.20241009.5633bcf
┣━━━ Builds          
┗━ ∑ ⏵ 0 │ ✔ 0 │ ⏸ 12 │ ⚠ Exited after 1 build failures at 21:22:36 after 13s
```
### Additional context

yes, flakes;

### Notify maintainers

i won't ping like ~3k ppls xD

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 ~ 𝑠𝑛𝑜𝑤𝑦 𝑝𝑙𝑎𝑐𝑒, 𝑓𝑢𝑙𝑙 𝑜𝑓 𝑓𝑙𝑎𝑘𝑒𝑠! 

╭──╴ on NixOS 24.11.0 ❄️  
┆ ~ 
╰─> nix-info -m                                                                                                                                                                                ❲✓ ❳ at ❗ 21:25 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.1-cachyos, NixOS, 24.11 (Vicuna), 24.11.20241004.bc947f5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/sdzpqjwx7pdx6lsq6llyfqqf7hspp83c-source`


╭──╴ on NixOS 24.11.0 ❄️  
┆ ~ 
╰─>                                                                                                                                                                                     was 5s ❲✓ ❳ at ❗ 21:25 
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347780
