From: "SuzanneSoy" <SuzanneSoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Regression: Brave browser is now missing IPFS integration
Date: Mon, 26 Aug 2024 11:24:01 +0000
Message-ID: <337446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337446
X-GitHub-Login: SuzanneSoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Brave browser lacks its built-in IPFS integration on recent builds.

This version of NixPKGs from 2 months ago has IPFS support:
5263155d866fb906de9ae157dd118322e6bbf21b 2024-06-12T20:27:20Z

This version of NixPKGs from yesterday does not have IPFS support:
192bd3730c7890fb4b3b427cf88acce47824fcf3 2024-08-25T11:55:08Z

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start `brave` from the command-line
2. Navigate to brave://ipfs (redirects to brave://ipfs-internals)
3. Error: "This site can’t be reached"

Alternative steps to reproduce:
1. Start `brave` from the command-line
2. Navigate to ipns://ipfs.tech/
3. Browser asks to open URL with xdg-open

### Expected behavior
The brave://ipfs page should be an internal IPFS status page.

The ipns://ipfs.tech/ page should load the page over IPFS (if needed automatically asking to enable IPFS).

### Screenshots
Incorrect behaviour (2024-08-25 version):

![brave://ipfs not loading](https://github.com/user-attachments/assets/e068f423-8802-421f-a517-3177cdad35f2)
![brave://ipfs-internals not loading](https://github.com/user-attachments/assets/c851f733-100c-4099-9bbf-4a623f511d3b)
![ipns://ipfs.tech/ trying to open using external xdg-open](https://github.com/user-attachments/assets/6c9dff3b-f65f-4d5f-8311-70553b2458d6)

Expected behaviour (2024-06-12 version):
![brave://ipfs-internals shows status](https://github.com/user-attachments/assets/ae836697-c0bf-482a-b039-5b46cc969162)
![ipns://ipfs.tech/ shows the page loaded over IPFS](https://github.com/user-attachments/assets/85364d98-c33a-465a-9028-46f9ae8a8070)

### Additional context
I'm using NixPKGs (a nix flake with all my installed packages, built with `nix build path:///home/me/flake/ --out-link /home/me/flake/result; PATH="/home/me/flake/result/bin:$PATH"`) on top of Linux Mint. This setup has not changed between the working and faulty versions.

When starting the new version, and then starting again the old version, the old version seems to have "forgotten" that IPFS was enabled, and asks to enable it again. It seems that the new version simply was compiled without IPFS support somehow, and erases that part of the settings.

### Notify maintainers

@uskudnik @rht @JeffLabonte @nasirhm @buckley310

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-119-generic, Linux Mint, 21.3 (Virginia), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20200829_f156513`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `not found`
```
Note: I build from a flake, instead of having a system-wide channel, which explains the `nixpkgs: not found` on my system.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337446
