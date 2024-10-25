From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: retroarchFull because of libretro citra core
Date: Fri, 25 Oct 2024 12:42:50 +0000
Message-ID: <351162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351162
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *retroarchFull*

### Build log
```
error: builder for '/nix/store/5656wcj8bwi6ziyjjrc94bj3c07x53vp-libretro-citra-unstable-2024-01-24.drv' failed with exit code 2;
       last 10 log lines:
       > ./src/common/assert.h:33:15: note: in definition of macro 'ASSERT'
       >    33 |         if (!(_a_)) {                                                                              \
       >       |               ^~~
       > src/audio_core/hle/ffmpeg_decoder.cpp:215:56: error: 'struct AVFrame' has no member named 'channels'
       >   215 |                 response.num_channels = decoded_frame->channels;
       >       |                                                        ^~~~~~~~
       > src/audio_core/hle/ffmpeg_decoder.cpp:222:75: error: 'struct AVFrame' has no member named 'channels'
       >   222 |                     for (std::size_t channel(0); channel < decoded_frame->channels; channel++) {
       >       |                                                                           ^~~~~~~~
       > make: *** [Makefile:417: src/audio_core/hle/ffmpeg_decoder.o] Error 1
```
### Additional context

When adding retroarchFull to your system packages it will fail to build because of the citra core.
It seems like the citra core is incompatible with the latest ffmpeg module.

### Notify maintainers

@aanderse
@edwtjo
@thiagokokada
@matthewbauer
@kolbycrouch

### Workaround
Use ffmpeg_6 as build input: https://github.com/NixOS/nixpkgs/blob/9801748d78845bda7f7b9d854edccef173a04c35/pkgs/applications/emulators/retroarch/cores.nix#L321

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351162
