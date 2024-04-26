From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `wineWowPackages`: No printers found
Date: Fri, 26 Apr 2024 19:37:52 +0000
Message-ID: <307042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307042
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
No printers are found if I run a program under Wine and use `wineWowPackages`.

### Steps To Reproduce
1. Make sure that you have at least one printer set up. On NixOS, you can do this by enabling `services.printing.cups-pdf`.
3. Run `nix-shell -p wineWowPackages.stable --run 'wine notepad.exe'`
4. Select File > Print…

### Expected behavior
A window appears that allows you to select a printer and print.

### Screenshots
#### What I expect to see
![A menu that allows the user to select a printer and print.](https://github.com/NixOS/nixpkgs/assets/5579359/6dcb4638-041d-43ea-889c-e42afed466a6)

#### What I actually see
![An error message pop-up that says “Before you can perform printer-related tasks such as page setup or printing a document, you need to install a printer. Please install one and retry.”](https://github.com/NixOS/nixpkgs/assets/5579359/98940ee6-5f7d-444a-bfd7-424b15c35559)

### Additional context
It’s only `wineWowPackages` that has this problem. If I use `winePackages`, `wine64Packages` or `wineWow64Packages`, it works fine.

### Notify maintainers

@avnik @7c6f434c @bendlas @jmc-figueira @reckenrode

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 23.11 (Tapir), 23.11.6621.dd37924974b9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

$ 
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307042
