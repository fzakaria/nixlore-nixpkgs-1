From: "deldotbrain" <deldotbrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mtdutils: FHS path invalid in NixOS
Date: Sat, 05 Oct 2024 18:20:29 +0000
Message-ID: <346710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346710
X-GitHub-Login: deldotbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `mount.ubifs` script in `mtdutils` runs `mount` with a hardcoded `/bin/mount` path. On NixOS, that path doesn't exist, preventing the script from mounting filesystems.

### Steps To Reproduce
1. Run e.g. `nix shell nixpkgs#mtdutils -c mount.ubifs --help`
2. The script exits abnormally with `/bin/mount: No such file or directory`

### Expected behavior
In the example above, the script should print the same output as `mount --help`.

### Notify maintainers
@skeuchel

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346710
