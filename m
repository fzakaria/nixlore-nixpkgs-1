From: "starptr" <starptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv: avfoundation crashes when launching from application bundle
Date: Sat, 21 Dec 2024 00:07:20 +0000
Message-ID: <366964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366964
X-GitHub-Login: starptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

On macos, when playing video containing spatial audio (eg. DTS-HD MA), selecting "Spatialize Stereo - Fixed" in the Sound menutray for the current device (eg. airpods pro) stops the video and automatically selects another device in the Sound menutray.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Configure mpv through `mpv.conf` to use avfoundation by writing: `ao=avfoundation`
2. Start mpv from the application bundle by double clicking the `mpv.app` through finder. This is supposed to allow coreaudiod to not crash when playing spatial audio.
3. Play a video with spatial audio (eg. DTS-HD MA).
4. Select "Spatialize Stereo - Fixed" in the Sound menutray.

## Expected behavior

Mpv should keep playing the current video and playback spatial audio for the current Sound device. This is the behavior observed when launching the official (first-party GitHub CI) build of the mpv application bundle.

## Screenshots

## Additional context

Some caveats of triaging this:
- ~~What is the correct way to launch the application bundle? While double-clicking mpv.app from Finder is appropriate for non-nix MacOS apps, I'm not sure if the same is true for the nix package `/nix/store/verylonghash-mpv-with-scripts-0.39.0/Applications/mpv.app`.~~ The non-with-scripts mpv derivation has an application bundle that behaves correctly. So this is most likely an issue where the with-scripts wrapper breaks the application bundle.

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.0.0, macOS 15.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/g9bw874w67bfsvg93szwnxxjxp4lphby-source`

## Notify maintainers

@AndersonTorres @fpletz @globin @Ma27

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366964
