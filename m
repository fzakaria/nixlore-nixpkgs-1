From: "mertalev" <mertalev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: immich: use jellyfin-ffmpeg instead of standard ffmpeg
Date: Mon, 28 Oct 2024 17:30:05 +0000
Message-ID: <351943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351943
X-GitHub-Login: mertalev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Hi! Immich maintainer here. I see that the Nix package for immich lists the standard FFmpeg build as a [dependency](https://github.com/NixOS/nixpkgs/blob/149c6e10e32b91f90cf4d523056f3c54d9675b8e/pkgs/by-name/im/immich/package.nix#L158). We highly suggest using [jellyfin-ffmpeg](https://github.com/NixOS/nixpkgs/blob/74411387f2c763a5c490025ae0595ff4d47e4b03/pkgs/development/libraries/jellyfin-ffmpeg/default.nix) instead for a number of reasons:
- We assume FFmpeg has been built with support for certain features and libraries
- We assume the custom filters and encoders added by the Jellyfin team are available
- This FFmpeg build has a number of important fixes and improvements not present in the standard build
- This is the build we use to test our transcoding pipeline

The current version of jellyfin-ffmpeg in Nix is 6.0.1-8 and will work without any incompatibility issues, but 7.0.2-5 (the current latest) would be ideal if possible.

Importantly, release v1.120.0 will use a different SW tone-mapping filter not in the standard build. This means that unless jellyfin-ffmpeg is used, HDR videos will fail to transcode and thumbnails for these videos will fail to be generated in the default configuration. 

### Notify maintainers

@dotlambda
@jvanbruegge

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351943
