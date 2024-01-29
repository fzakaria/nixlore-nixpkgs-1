From: "carlosvigil" <carlosvigil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Simplify the current, breaking, Keyd module & configs
Date: Mon, 29 Jan 2024 16:27:48 +0000
Message-ID: <284797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284797
X-GitHub-Login: carlosvigil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Dictionary/Object based config of Keyd has resulted in many (closed) issues and overcomplicated solutions. The original config structure is an INI styled `\n` seperated file. The current implementation is exceedingly complicated for what should be a `\n` seperated string or array/list.

It also blocks the use of layout files. Keymap layouts can be `include`d in `.conf` files. The `keyd.<keyboards>` object creates `.conf` files with a forced `keyd.<keyboards>.ids` (resulting in : `[ids]\n"*"`) field, both results being explicitly forbidden by Keyd in their manpage under layouts.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the latest Keyd from stable or unstable (2.4.2/2.4.3)
2. Port a keyd config to the nix options for the keyd package

### Expected behavior
The clear, concise configurability of Keyd as intended by its design. Produce layout files with no file extention, and without a forced `[ids]` field. Allow the use of a simple string to write `.conf` files. Allow access to the Keyd binary.

### Additional context
Maintainers should experience how this exacerbates the UX, by porting original keyd configs to the current form of various dictionaries: which don't allow certain symbols on either `<key>` or `<value>`, all keys and values possibly requiring individual wrapping in quotations, and then semicolon termination on each, then, subsequent wraps of curly braces. All to find out it doesn't work, and also without access to the keyd binary for easier debugging. Then, compare that experience to building and configuring Keyd on any other linux distribution in 5-15 minutes. Perhaps that will deliver the undertanding that dictionaries are an exceedingly nonoptimal solution to a `\n` terminated string.

### Notify maintainers

@woojiq @peterhoeg

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.74, NixOS, 24.05 (Uakari), 24.05pre576254.ae5c332cbb58`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284797
