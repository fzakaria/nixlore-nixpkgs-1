From: "quantum9Innovation" <quantum9Innovation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sleek-todo does not respect `NIXOS_OZONE_WL`
Date: Tue, 07 Jan 2025 05:32:23 +0000
Message-ID: <371690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371690
X-GitHub-Login: quantum9Innovation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #340432 for a very similar issue with Zettlr

## Describe the bug

https://github.com/NixOS/nixpkgs/blob/45c7a57f8cf2b3ccd5f02251e709ce87351a5834/pkgs/by-name/sl/sleek-todo/package.nix

Since sleek-todo is an Electron app, it needs to be run with certain command-line arguments on Wayland (specifically `--ozone-platform-hint=auto`). In NixOS, setting the `NIXOS_OZONE_WL` environment variable to `1` should automatically tell packages to use this command-line argument, but this requires integrating it into the package file (see https://github.com/NixOS/nixpkgs/blob/66ca9869c7588aaf8077e454674877c382b91451/pkgs/applications/misc/zettlr/generic.nix#L33 for an example). The sleek-todo package does not currently do this, which results in pixelated and glitchy graphics on Wayland unless it is manually run with the correct command-line arguments. This should be a pretty simple fix, as it has been implemented before for many other Electron apps by creating a binary wrapper.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Run `nix run nixpkgs#sleek-todo` on a Wayland DE and observe graphical defects

## Expected behavior

If `NIXOS_OZONE_WL=1`, `sleek-todo` should be run with the appropriate command-line arguments to avoid any graphical defects on Wayland.

## Screenshots

![pixelated sleek-todo app](https://github.com/user-attachments/assets/33e7ce5b-dc7b-4722-987a-927c6d092c30)

## Additional context

Should be a copy-and-paste fix from #340443 (see diff adding command-line arguments).

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05.20250102.6df2492`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/apfqvr9kddcl6fscjvb92p4xdrqzcwk0-source`
```
## Notify maintainers

@ByteSudoer

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371690
