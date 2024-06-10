From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GJS programs need to be wrapped specially
Date: Mon, 10 Jun 2024 15:07:16 +0000
Message-ID: <318830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318830
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
See https://gitlab.gnome.org/GNOME/gjs/-/blob/1.80.2/modules/script/package.js#L38. The name of the js file is used to decide the resource file path. When the js file is wrapped by the wrapGAppsHook, the js file is moved to `.<original name>-wrapped` and a wrapper is generated to run this js file. The js file is run with shebang and the wrapped name is used by gjs. So the resource file can't be found.

### Steps To Reproduce
See https://github.com/NixOS/nixpkgs/pull/318829 for example.

### Expected behavior
When wrap the gjs script the file name is not changed.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@NixOS/gnome

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318830
