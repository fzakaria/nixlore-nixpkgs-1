From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libplacebo: fails to compile shader on vulkan
Date: Fri, 30 May 2025 15:35:08 +0000
Message-ID: <412382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412382
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using MPV, which uses libplacebo for hardware rendering and playing any video, the video will only render as solid purple and verbose log output about a shader compilation failure is printed.

This has been reproduced both on nVidia proprietary drivers and on amdgpu.

### Steps to reproduce

Play any video with MPV. I have reproduced this both with an AV1 encoded WEBM video and an h264 encoded MKV video. I suspect it happens regardless of the format.

### Expected behaviour

The video renders correctly.

### Screenshots

![Image](https://github.com/user-attachments/assets/d65a6664-5d58-4f46-bcee-c66fead42c9d)

### Relevant log output

```console
https://gist.github.com/LordMZTE/4d25f75dc969383af3c6272479cf9843
```

### Additional context

The issue is fixed by reverting this libplacebo update: https://github.com/NixOS/nixpkgs/commit/19b0dd56a138b62be1c406ad7031ce8852af40eb (hence why I've opened this against libplacebo)

The issue can be worked around by forcing MPV to use OpenGL with `--gpu-api=opengl`.

The color is solid blue with default configuration, it only becomes purple with `--vo=gpu-next`.

I have not managed to find any relevant issues in libplacebo's issue tracker.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.11 (Xantusia), 25.11.20250529.7f8ad4f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/8jsgwn0djv8y62bv7q2knav74scjxp8j-source`

### Notify maintainers

@primeos 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412382
