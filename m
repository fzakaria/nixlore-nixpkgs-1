From: "atimofeev" <atimofeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: homepage-dashboard: cache dir is not cleared upon version upgrade
Date: Wed, 02 Oct 2024 22:08:06 +0000
Message-ID: <346016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346016
X-GitHub-Login: atimofeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Looks like `homepage-dashboard` has incompatible cache between it's own patch versions.
But the cache dir `/var/cache/private/homepage-dashboard` is not cleared upon version upgrade with nix.

### Steps To Reproduce

- Setup and use `homepage-dashboard` version 0.9.6 
- Update flake input: `homepage-dashboard` is upgraded to 0.9.10
- Open `homepage-dashboard` in browser and press `Ctrl-Shift-R`
- JS scripts are now broken for your installation, persisting even through restarts and rebuilds

### Expected behavior
- It just works

### Screenshots
![image](https://github.com/user-attachments/assets/c09e3a80-a299-4a65-9fae-d3937f55ba53)

### Workaround
- Manually remove old cache in `/var/cache/private/homepage-dashboard`

### Notify maintainers
@jnsgruk 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3-zen1, NixOS, 24.05 (Uakari), 24.05.20240606.9b5328b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/x887lkxvgnrrcfgrzz351qhfvvrkm80x-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346016
