From: "niknetniko" <niknetniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM not localized when using Plasma 6
Date: Fri, 21 Jun 2024 14:00:41 +0000
Message-ID: <321520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321520
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
SDDM is not localized when using Plasma 6. I have configured it to be in another language, and all of Plasma and other programs respect it, except SDDM.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set the locale of the system to something, e.g. `i18n.defaultLocale = "nl_BE.UTF-8";`
2. Use Plasma (6).
3. Observe that SDDM is still in English.

### Expected behavior
SDDM is shown in my language.

### Additional context

My config contains:
```nix
i18n.defaultLocale = "nl_BE.UTF-8";
i18n.supportedLocales = ["en_GB.UTF-8/UTF-8" "nl_BE.UTF-8/UTF-8" "fr_BE.UTF-8/UTF-8"];
```
and
```console
$ cat /etc/locale.conf 
LANG=nl_BE.UTF-8
```
### Notify maintainers

@abbradar @ttuegel @k900

(not sure if it is the package or the NixOS module that causes the issue)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.5, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(niko): `"android-nixpkgs"`
 - channels(root): `"android, nix-ld, nixos"`
 - nixpkgs: `/nix/store/pfqbxdicyksnqda6h5xv285sx7vamwzd-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321520
