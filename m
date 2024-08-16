From: "mipmip" <mipmip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sc-im: aligning a selection of cell's cause crash
Date: Fri, 16 Aug 2024 14:34:36 +0000
Message-ID: <335130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335130
X-GitHub-Login: mipmip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Sc-im crashes with buffer overflow when trying ot align a visual selection.
```
*** buffer overflow detected ***: terminated
[1]    1081326 IOT instruction (core dumped)  sc-im
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. enter text in A1 (`< blabla`)
2. enter text in A2 (`<blabla`)
3. visual select both cell's
4. use `f + }` to align right.

### Expected behavior
both cells should align right.

### Screenshots

https://github.com/user-attachments/assets/269a93cd-83f8-4dcf-9923-02b170f6ce06

### Additional context
The upstream issue is here: https://github.com/andmarti1424/sc-im/issues/884

### Notify maintainers
@dotlambda

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240531.805a384`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/i1aw9jjgxcvyd642s12kw3iasmarwd42-source`output here
```
---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335130
