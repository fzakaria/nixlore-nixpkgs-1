From: "iwinux" <iwinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HUGE output size of `python311Packages.jupyter-server` on Darwin
Date: Wed, 27 Mar 2024 07:12:51 +0000
Message-ID: <299427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299427
X-GitHub-Login: iwinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Both [python311Packages.jupyter-server.aarch64-darwin](https://hydra.nixos.org/job/nixpkgs/trunk/python311Packages.jupyter-server.aarch64-darwin) and [python311Packages.jupyter-server.x86_64-darwin](https://hydra.nixos.org/job/nixpkgs/trunk/python311Packages.jupyter-server.x86_64-darwin) have a ridiculously huge output size of 1.6GB.

On close inspection, there're 2 large files in `<store-path>/lib/python3.11/site-packages/jupyter_server/static`:

- `favicon.ico` - 772MB
- `favicons/favicon.ico` - 772MB

### Steps To Reproduce

1. open https://hydra.nixos.org/job/nixpkgs/trunk/python311Packages.jupyter-server.aarch64-darwin
2. click "Charts" and see "Output size"

### Expected behavior

As a Python package with only `.py` / `.pyc` files and bundle static assets, its output size should be no more than 5MB. The latest build of [python311Packages.jupyter-server.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/trunk/python311Packages.jupyter-server.x86_64-linux) has an output size of 3.87MB.

### Notify maintainers

@mweinelt / @natsukium

### Metadata
```console
system: "aarch64-darwin", multi-user?: no, version: nix-env (Nix) 2.18.1, nixpkgs: /nix/store/5x0f1clpr0bdk4vimxmsdw6dhn4q9mzh-source
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299427
