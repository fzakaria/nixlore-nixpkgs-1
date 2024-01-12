From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [jupyter-notebook] regression: command mode keyboard shortcuts broke with jupyterlab-4.0.7
Date: Fri, 12 Jan 2024 16:59:18 +0000
Message-ID: <280539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280539
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When in command mode, usually you can do things like move up and down cells with up/down arrow keys and j/k; you can create new cells with 'a' for 'above' and 'b' for 'below'.

With the latest version of jupyter notebook these shortcuts are broken.

This bisects to `39bd27fd2e71dbcf87efdb675500496fa3cd2633`, and further it bisects within jupyterlab to the commit which tagged 4.0.7 (the prior commit to that works).

Unfortunately with the way jupyter notebook and its dependency jupyterlab is built, I've been unable to further bisect. I've been able to build each of these in developer mode and reproduce the issue but not jupyter notebook such that its jupyterlab is picking up my copy of a checkout of jupyterlab for bisectoin.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Run jupyter notebook
2. Ensure you're in command mode,
3. Press 'b' to add a cell below.
4. Press j and k to or the arrow keys to move up and down cells

### Expected behavior

A cell should be created, and it should be possible to move between cells in command mode.

### Notify maintainers

@NixOS/jupyter @GaetanLepage @natsukium @thomasjm 

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280539
