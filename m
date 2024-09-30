From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: make-disk-image.nix sometimes fails with "This operation requires a freshly checked filesystem. Please run e2fsck -fD on the filesystem."
Date: Mon, 30 Sep 2024 11:58:41 +0000
Message-ID: <345492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345492
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Sometimes `make-disk-image.nix` fails with
```
This operation requires a freshly checked filesystem.

Please run e2fsck -fD on the filesystem.
```
at https://github.com/NixOS/nixpkgs/blob/16524a25426bd886b43dd41ebab1472a6a1a8fad/nixos/lib/make-disk-image.nix#L566

Funnily enough I haven't seen this failure mode in Hydra. Only on my own machines on EC2.

It is in a line that is related to deterministic builds. I expect the problem to go away if you set `deterministic = false`.

### Steps To Reproduce
Build an image with `make-disk-image.nix`

### Expected behavior

The image succeeds to build.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/345492
