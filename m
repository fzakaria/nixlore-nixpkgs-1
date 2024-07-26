From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ffmpeg` -> `frei0r` -> `opencv` -> `ffmpeg` circular dependency
Date: Fri, 26 Jul 2024 14:21:57 +0000
Message-ID: <330181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330181
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

- `ffmpeg` optionally depends on `frei0r` if the `withFrei0r` option is set
    (or if `withFullDeps` is set or if using the `ffmpeg-full` variant)
- `frei0r` depends on `opencv`
- `opencv` depends on `ffmpeg`

This means that
1. `ffmpeg-full` depends on `ffmpeg`, so you essentially have to build `ffmpeg` twice
2. You can't override the default `ffmpeg` to be `ffmpeg-full`
    (or any variation of `ffmpeg` that sets `withFrei0r = true`)

### Steps To Reproduce
Steps to reproduce the behavior:

1. Apply the following overlay to nixpkgs:
    ```nix
    final: prev: {
      ffmpeg = prev.ffmpeg.override { withFrei0r = true; };
      # or
      # ffmpeg = prev.ffmpeg-full;
    };
    ```

2. Try to build `ffmpeg`

4. Observe "infinite recursion encountered" error:
    ```
    error:
           … while evaluating derivation 'opencv-4.9.0'
           … while evaluating attribute 'buildInputs' of derivation 'opencv-4.9.0'
           … while evaluating derivation 'ffmpeg-6.1.1'
           … while evaluating attribute 'buildInputs' of derivation 'ffmpeg-6.1.1'
           … while evaluating derivation 'frei0r-plugins-2.3.2'
           … while evaluating attribute 'buildInputs' of derivation 'frei0r-plugins-2.3.2'
           error: infinite recursion encountered
    ```

### Expected behavior

Build succeeds. I am honestly not sure, how this circular dependency could be avoided, though.

### Notify maintainers

@Atemu
@arthsmn
@jopejoe1
@cillianderoiste
@basvandijk

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330181
