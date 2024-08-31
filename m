From: "Saturn745" <Saturn745@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Opening Firefox opens Librewolf (if installed)
Date: Sat, 31 Aug 2024 04:37:14 +0000
Message-ID: <338537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338537
X-GitHub-Login: Saturn745
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When you install both Firefox and Librewolf, launching Firefox will cause Librewolf to be opened instead.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable both Firefox and Librewolf (This happened with both the module and adding it to systemPackages)
2. Launch Firefox
3. See that Librewolf actually opens

### Expected behavior
Firefox actually opens instead of Librewolf

### Additional context
I am not sure how much this helps, but I went through the Firefox wrapper and ran the binary manually, and it does launch Firefox, and after a bit more tinkering, it seems to be caused by this variable `MOZ_LEGACY_PROFILES='1'` as setting it and running the executable causes Librewolf to open, and not setting it launches regular Firefox.

### Notify maintainers
@lovesegfault @mweinelt 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.11 (Vicuna), 24.11.20240828.71e91c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(galaxy): `"home-manager-23.05.tar.gz"`
 - nixpkgs: `/nix/store/887hpp8a2i99n9jjwcvz6qkhhhqsvzkg-source`


```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338537
