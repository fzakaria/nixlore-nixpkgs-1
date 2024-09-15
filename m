From: "martonivan" <martonivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ansible-lint have PYTHON_PATH infiltrated from the external environment
Date: Sun, 15 Sep 2024 16:18:34 +0000
Message-ID: <342098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342098
X-GitHub-Login: martonivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've got a nixvim flake that ships neovim with some dependencies. The flake.nix can be found here: https://github.com/martonivan/nixvim/blob/main/flake.nix

Calling ansible-lint (indirectly) from within neovim (by ansible-language-server) fails, because it tries to use python libraries with unmatching version due to the inherited PYTHONPATH environment variable. 


### Steps To Reproduce
1. Clone my repo
2. Remove the nixpkgs overlay of ansible-lint
3. Make ansible-lint running by eg. opening an ansible yaml.

### Expected behavior
Would be nice to have the resetted PYTHONPATH variable natively as it is in my overlay, since all its python dependencies must be already included in the dependencies.

### Notify maintainers
@sengaya

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342098
