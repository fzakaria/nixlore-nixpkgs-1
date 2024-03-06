From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wslview not copied to applications dir
Date: Wed, 06 Mar 2024 05:36:31 +0000
Message-ID: <293671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293671
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing `wslu` is not placing the `wslview.desktop` in the correct directory for it to be found by xdg-mime.

### Steps To Reproduce
Install wslu using Nix.

### Expected behavior
Two things happen:
1. Running `xdg-mime default wslview.desktop text/html` should set wslview as the default hander (you can check if it worked by running `xdg-mime query default text/html`)
2. `wslview.desktop` shows at ` ~/.nix-profile/share/applications/`. This is probably causing 1. to not work.

### Screenshots
N/A

### Additional context
I added a workaround in the mean time:
https://github.com/giggio/dotfiles/commit/e4ce4dd99c13a2f00bfc66d2c2a051fc3dce3ceb

### Notify maintainers

@JamieMagee 

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.146.1-microsoft-standard-WSL2, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293671
