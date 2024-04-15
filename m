From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME: Updating extension to v46 actually breaks some extensions for GNOME 45
Date: Mon, 15 Apr 2024 10:31:27 +0000
Message-ID: <304236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304236
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It looks like https://github.com/NixOS/nixpkgs/pull/302860 is merged ahead of https://github.com/NixOS/nixpkgs/pull/291339. However, some extensions like https://github.com/aunetx/blur-my-shell, https://github.com/CleoMenezesJr/weather-oclock or https://gitlab.gnome.org/GNOME/gnome-shell-extensions actually only target `shell-version` on 46, which breaks these extensions on 45.5. 

### Steps To Reproduce
1. Install some extensions that only targeted on 46, like https://github.com/aunetx/blur-my-shell
2. gnome 45.5 then refuse to activate that because it does not add `45` to supported `shell-version`

### Expected behavior
gnome 45.5 should be able to install these extensions

### Screenshots
![图片](https://github.com/NixOS/nixpkgs/assets/65808665/aa182e93-f264-4a80-bd94-f053879deb22)


### Additional context
Maybe we can:
- Temporary revert https://github.com/NixOS/nixpkgs/pull/302860, so we can restore extension function for now.
- Add a simple check, so only extensions that added `45` will be updated.

### Notify maintainers
@msfjarvis

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.5, NixOS, 24.05 (Uakari), 24.05.20240412.cfd6b5f`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/yy5l09gfsagkv8rswblknmsjc2gyr20d-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304236
