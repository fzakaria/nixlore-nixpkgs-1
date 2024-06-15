From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: vulkan is not an allowed implementation
Date: Sat, 15 Jun 2024 10:37:00 +0000
Message-ID: <320030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320030
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

vaapi on amd cards [requires `--use-angle=vulkan`](https://wiki.archlinux.org/title/Chromium#Hardware_video_acceleration).

### Steps To Reproduce

Steps to reproduce the behavior:

In wayland, with `NIXOS_OZONE_WL=1`:

```
❯ chromium --use-angle=vulkan
[6893:6893:0615/112355.605938:ERROR:gl_factory.cc(120)] Requested GL implementation (gl=egl-angle,angle=vulkan) not found in allowed implementations: [(gl=egl-angle,angle=opengl),(gl=egl-angle,angle=opengles),(gl=egl-gles2,angle=none),(gl=egl-angle,angle=swiftshader)].
```

### Expected behavior

vulkan to be allowed

### Additional context

Per [upstream issue](https://issues.chromium.org/issues/334275637), a [one-liner patch](https://chromium.googlesource.com/chromium/src/+/9ca21ac45af570ce11a1b0b96fdb163985b59178%5E%21/#F0) is needed to enable it.

Arch Linux [recently added it](https://gitlab.archlinux.org/archlinux/packaging/packages/chromium/-/merge_requests/6).

Now that #306791 is in nixos-unstable, now's a good time to enable this.

Note, upstream did [revert the change](https://chromium-review.googlesource.com/c/chromium/src/+/5568860) - there's probably some edge case, _but_ it requires `--use-angle=vulkan` to be explicitly passed and AFAIK, there are no bug reports from Arch Linux users. It's very useful for AMD users.

### Notify maintainers

@emilylange, @networkexception, @Kiskae 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320030
