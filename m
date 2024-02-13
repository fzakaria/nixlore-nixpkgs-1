From: "imrejonk" <imrejonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GnuCash reports viewer broken with nvidia on Xorg (workaround available)
Date: Tue, 13 Feb 2024 19:43:35 +0000
Message-ID: <288641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288641
X-GitHub-Login: imrejonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Opening any report yields a blank page. Fiddling with report options doesn't help.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install 'gnucash' package from nixos-23.11 channel.
2. Open a GnuCash file with some transactions, for example the test file below.
3. Navigate using the menu bar to Reports -> Income & Expense -> Cash Flow. Witness a blank page.

Test file (gzip-compressed in order to pass GitHub upload restrictions):  
[test.gnucash.gz](https://github.com/NixOS/nixpkgs/files/14271301/test.gnucash.gz)

### Expected behavior
The page should look like this:

![gnucash-working](https://github.com/NixOS/nixpkgs/assets/48715395/b1e1d9b2-77f1-4875-a0df-b68e1b5c3520)

### Screenshots
But on NixOS 23.11, it looks like this:

![gnucash-broken](https://github.com/NixOS/nixpkgs/assets/48715395/e79985f9-05df-47f5-8334-4d97e575d5c6)

### Additional context
WORKAROUND: start GnuCash with this environment variable:
```
WEBKIT_DISABLE_COMPOSITING_MODE=1 gnucash test.gnucash
```
Possibly related information I've found online:
- https://askubuntu.com/a/1409671
- https://github.com/NixOS/nixpkgs/issues/14105
- https://github.com/NixOS/nixpkgs/issues/37962

### Notify maintainers

@domenkozar @AndersonTorres @rski @nevivurn

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[imre@oyster:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 23.11 (Tapir), 23.11.4195.809cca784b9f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288641
