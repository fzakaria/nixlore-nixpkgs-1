From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wofi-emoji doesn't properly embed its dependencies
Date: Wed, 03 Jan 2024 15:16:27 +0000
Message-ID: <278502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278502
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When `wtype` and `wl-copy` are not in system `PATH`, `wofi-emoji` script can't use them. Seems like `buildInputs` is not enough. Maybe using `writeShellApplication` or manually adding a PATH at the beginning of the script would fix the issue.

Also the script is now in a fork: https://github.com/Zeioth/wofi-emoji/
*Edit: it has been updated in `src` but not in `meta.homepage`*.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try the script without `wtype` and `wl-copy` in current PATH.
2. It won't type nor copy the emoji

### Notify maintainers

@ymarkus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278502
