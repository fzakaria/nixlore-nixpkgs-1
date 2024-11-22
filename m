From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: desktopToDarwinBundle: 16x and 32x app icons are broken
Date: Fri, 22 Nov 2024 17:46:51 +0000
Message-ID: <358210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358210
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I noticed that some app bundles that are created through `desktopToDarwinBundle` have icons that appear corrupted when viewed in Finder. This seems to only apply to 16x16 and 32x32 icon sizes.

| 16x16 | 32x32 | 64x64 |
| ---- | ---- | ---- |
| ![image](https://github.com/user-attachments/assets/4d6a7857-9d52-42d3-a899-a1dda3dafc56) | ![image](https://github.com/user-attachments/assets/e7739721-0ce5-4414-a99e-60bff7a07aac) | ![image](https://github.com/user-attachments/assets/3aaefbe5-3c58-4fe6-b4a7-0b311308bf1b) |

The affected apps in the screenshot are `dsview`, `ghidra` and `pulseview` (that version of `q2pro` is WIP and not present in nixpkgs yet, but it also suffers from the same problem).

App bundles created through different means don't seem to have this issue (example: `openboardview`, `kitty`, `1password`, `vscode`)

## Steps To Reproduce

1. Install `pulseview` (`systemPackages` or through `home-manager`)
2. Open nix application bundle directory in Finder
3. Set view icon size to 16x16 or 32x32

## Expected behavior

App icons should show up in Finder correctly

## Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.8`
 - channels(carlossless): `"darwin, home-manager"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358210
