From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUPS driver cups-brother-hll2350dw produces output with extra margin added
Date: Sun, 05 May 2024 22:59:35 +0000
Message-ID: <309397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309397
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On a Brother HL-L2350DW printer, using the cups-brother-hll2350dw driver adds an extra margin.  The exact same driver version on Ubuntu (which was installed manually from the same .deb as nixpkgs uses).

See below picture of a print made from an Ubuntu VM, and from NixOS

### Steps To Reproduce
Steps to reproduce the behavior:
1. Printer configured with `model = "brother-HLL2350DW-cups-en.ppd";`
2. Print CUPS test-page
3. Observe page printed with approximately 22mm top margin and 7.5mm left margin; bottom and right margin lines are not visible as they appear to be shifted completely off of the page

### Expected behavior
Page will print with all margin lines visible

### Screenshots
![IMG_20240505_153758_486](https://github.com/NixOS/nixpkgs/assets/669650/6cf86428-2529-4a04-8ff2-b5df2766ceba)

### Additional context


### Notify maintainers
@sternenseemann

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
aidenn@mutsumi ~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.65, NixOS, 23.11 (Tapir), 23.11.20231205.a804fc8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(aidenn): `""`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309397
