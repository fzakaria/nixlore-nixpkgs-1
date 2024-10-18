From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: renpy
Date: Fri, 18 Oct 2024 10:26:42 +0000
Message-ID: <349505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349505
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build renpy

### Build log

The issue:

```
ffmedia.c: In function ‘decode_audio’:
ffmedia.c:693:30: error: ‘AVFrame’ has no member named ‘channel_layout’; did you mean ‘ch_layout’?
693 |             converted_frame->channel_layout = AV_CH_LAYOUT_STEREO;
    |                              ^~~~~~~~~~~~~~
    |                              ch_layout
```

### Additional context

#337855 

```nix
(renpy.override { ffmpeg = ffmpeg_6; })
``` builds fine

Latest RenPy tag in the repo is still 8.3.1 

Upstream fix https://github.com/renpy/renpy/pull/5687 merged.

> This needs to wait for us to drop Windows 7 support, which will happen in the 8.4 release cycle.

```nix
renpy.overrideAttrs (x: { patches = x.patches ++ [
  (fetchpatch {
    url="https://github.com/renpy/renpy/pull/5687.patch";
    hash="sha256-XtCH5CjF9VtkKFgs7ormBVNaOFcg9lJljdQm5oR7jKI=";
})];})
``` builds fine.

So the question is: which is better to submit as a stop-gap build fix PR until the upstream release?

### Notify maintainers

@ShadowRZ 

### Metadata

Should not be relevant…

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349505
