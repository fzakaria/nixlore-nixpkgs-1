From: "kjkent" <kjkent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sshd prevents adding options to user
Date: Thu, 31 Oct 2024 19:47:52 +0000
Message-ID: <352702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352702
X-GitHub-Login: kjkent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Apologies in advance if this is intended behavior or my lack of Nix understanding._

### Describe the bug

Adding options to a user causes NixOS to fail to build with:
```text
 error: The option `users.users' in module `/nix/store/wb6agba4kfsxpbnb5hzlq58vkjzvbsk6-source/nixos/modules/services/networking/ssh/sshd.nix' would be a parent of the following options, but its type `attribute set of (submodule)' does not support nested options.
        - option(s) with prefix `users.users.kjkent' in module `/nix/store/hmdz2jljr24d6aassl32j4fdq6ycvgbn-source/user'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Add the following to NixOS flake config
```Nix
options = {
    users.users.${user} = with lib; {
      email = mkOption { type = types.str; };
    };
};
```
### Expected behavior
sshd does not interfere with adding an option to a user spec

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352702
