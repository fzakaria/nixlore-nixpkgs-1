From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to use nodejs_16 because it is EOL
Date: Mon, 04 Mar 2024 04:48:54 +0000
Message-ID: <293172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293172
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Some packages, e.g. `grammarly-languageserver` *requires* nodejs_16 (znck/grammarly#334), but I cannot override the nodejs version of the package to nodejs_16 because it is EOF.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Override nodejs version of some nodejs package by doing
   ```nix
   (nodePackages_latest.grammarly-languageserver.overrideAttrs (old: {
     nodejs = pkgs.nodejs-16_x;
   }))
   ```
2. See the error message.

### Expected behavior
Allow forcing the use of EOL packages, or maybe officially state that this is not supported and mark the package as broken.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/293172
