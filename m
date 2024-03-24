From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tokodon does not respect Content Font setting
Date: Sun, 24 Mar 2024 08:22:53 +0000
Message-ID: <298569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298569
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Font is set to "Serif" which I have aliased to a list of fonts starting with Crimson Pro. This is however not a problem with the alias, as the issue also occurs when setting a specific font family directly.
![image](https://github.com/NixOS/nixpkgs/assets/2588851/73a2c3fa-d5d5-4882-aeb5-232371c8f3f3)

Yet, this is not actually reflected in the posts view:
![image](https://github.com/NixOS/nixpkgs/assets/2588851/b9f2df98-8706-4c89-9f17-19433b6cbfdc)

Interestingly the "In reply to xxxx" bit *does* use the correct font, but it is the only place I have found so far that does.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `kdePackages.tokodon`
2. Set Content Font to something easily recognizable
3. Observe lack of said font in the app

### Expected behavior
Posts should be displayed with the font(s) chosen in settings.

### Additional context
This was actually working around the time of the initial Plasma 6 release and has regressed since.

### Notify maintainers

@K900 @matthiasbeyer 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05.20240323.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/store/p2590wn9v4a6fp0clvm0gdabqglg6s3d-source`
```

(local copy of nixos-unstable with an experimental patch for an unrelated package on top)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298569
