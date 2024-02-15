From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake: the setup hook breaks with `__structuredAttrs = true`
Date: Thu, 15 Feb 2024 13:09:37 +0000
Message-ID: <289037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289037
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The cmake setup hook breaks with `__structuredAttrs = true`.

### Steps To Reproduce

Write a derivation that uses `cmake` with `__structuredAttrs = true` and set `cmakeFlags` to a list with >1 element.
The build hook always treats `$cmakeFlags` as a normal variable, so it uses only the first array element.

### Expected behavior

The flags get passed to cmake

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Solution used in the npm hook:

https://github.com/NixOS/nixpkgs/blob/085589047343aad800c4d305cf7b98e8a3d51ae2/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh#L17-L26

Workaround: use `cmakeFlagsArray` instead.

### Notify maintainers

@teto @ttuegel @LnL7 @AndersonTorres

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
GitHub: https://github.com/NixOS/nixpkgs/issues/289037
