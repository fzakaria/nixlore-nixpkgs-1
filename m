From: "jotapesse" <jotapesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipe-viewer 0.5.3 error: /bin/mpv: No such file or directory
Date: Thu, 02 Jan 2025 18:06:09 +0000
Message-ID: <370319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370319
X-GitHub-Login: jotapesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

On NixOS unstable, [pipe-viewer 0.5.3](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/video/pipe-viewer/default.nix#L109) builds and runs fine, you can also search videos normally. However, trying to play any video will always fail with the same error related to a missing `mpv` related file or directory, therefore preventing the mpv playback to start on a new terminal window:

`sh: line 1: /nix/store/pvjpwln32pg632pi240skc1ihc45pwvk-mpv-with-scripts-0.38.0/bin/mpv: No such file or directory`

This used to work properly before. Explicitly installing/building `mpv` on NixOS unstable doesn't not help at all and `mpv` works perfectly fine on its own on the terminal console;

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install/build [pipe-viewer 0.5.3](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/video/pipe-viewer/default.nix#L109) on NixOS unstable;
2. Run pipe-viewer on terminal and search for any video;
3. Try to play any of the youtube videos;

## Expected behavior

The video playback should work perfectly fine using mpv on a new terminal window.

## Metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.7, NixOS, 25.05 (Warbler), 25.05beta729683.88195a94f390`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos, nixos-2411-24.11, nixos-small"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

## Notify maintainers

@ju1m 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370319
