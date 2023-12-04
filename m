From: "AshleyYakeley" <AshleyYakeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gst_all_1.gst-plugins-good is missing soup, needed for radiotray-ng
Date: Mon, 04 Dec 2023 02:00:48 +0000
Message-ID: <271960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271960
X-GitHub-Login: AshleyYakeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[According to the GStreamer website,](
https://gstreamer.freedesktop.org/documentation/soup/souphttpsrc.html) the "good" plugins package should contain the "soup" plugin. However, the nix package `gst_all_1.gst-plugins-good` does not.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install packages `gst_all_1.gstreamer.bin` and `gst_all_1.gst-plugins-good`
2. run `gst-inspect-1.0 | grep soup`

Result: nothing found.

As a result, `radiotray-ng` cannot play any streams, failing with "could not create souphttpsrc element".

### Expected behavior
`gst_all_1.gst-plugins-good` should include `soup`.

### Notify maintainers

`gst_all_1.gst-plugins-good`: @matthewbauer @lilyinstarlight
`radiotray-ng`: @dtzWill

### Metadata

```console
[chalice:~]$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 23.11 (Tapir), 23.11.20231128.7c4c205`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - channels(ashley): `""`
 - nixpkgs: `not found`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271960
