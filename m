From: "ccritter" <ccritter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nice-dcv-client: 2021.2.3797 -> 2024.0.8004
Date: Sun, 01 Jun 2025 02:48:53 +0000
Message-ID: <412817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412817
X-GitHub-Login: ccritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.aws.amazon.com/dcv/latest/adminguide/doc-history-release-notes.html#dcv-2024-0-19030-1

Would fix #361129

This package has been out of date for a few years now, so I took a blank canvas approach to updating it here... but this is my first contribution to nixpkgs so I'm probably breaking a handful of conventions. Some notes:
- I started banging my head against this in January, poking at it in my free time here and there, brute forcing learning the nix packaging process as I went. The source package updated a handful of times as I was progressing, so each one I had to check with fresh eyes. Hopefully I've trimmed the cruft from the past iterations, but if anything looks off that's probably why.
- The old version used the `.rpm` package source; at the time I started working on this, the latest `.rpm` depended on the unsafe `openssl_1_1`. I swapped to the `.deb` which didn't seem to have this issue, but it's possible the `.rpm` has been updated to remove this dependency -- let me know if there's a reason to go back down that route.
- `dcvviewer` in the `lib` folder is the main executable run by the script in `bin`, not sure if that should have `wrapGApp` run explicitly on it -- the `autoPatchElf` seems to do the job, I'm just not sure if it would be breaking in some subtle way.
- The package as downloaded included a large number of libraries along with it. I'm unsure of the best practice here, and I didn't spot it in the contributing documentation (though I could have missed it). Do I keep all the bundled libraries, or point the patched files to the nixpkg'd equivalents? I opted for the latter here to keep the install size down, and only copied the libs that appeared unique to this package. `buildInputs` only includes the packages that were explicitly called out by `patchelf --print-needed` for those copied libraries. Please let me know if I should bring back those bundled libs, but I was having some build/runtime issues with the mixed nixpkgs and bundled libs which is the other reason I went down the route of primarily nixpkgs.
  - The lib folder from the source package included a bunch of libraries that didn't seem explicitly needed for the program to launch; probably dependencies of the other bundled libraries.
  -
    nixpgs including libraries that were bundled but didn't appear necessary
- dav1d
    - expat
    - libffi
    - fontconfig.lib
    - freetype
    - fribidi
    - graphene
    - harfbuzzFull
    - json-glib
    - lmdb
    - nghttp2.lib
    - orc
    - pcre2
    - pixman
    - libpsl
    - libtiff
    - libvpx
    - kdePackages.wayland
    - a few Xorg packages
    - webrtc-audio-processing_1
    - libz

- I hit some issues around some gstreamer functionality, but I suspect I have some issues with my own system's configuration. I would love is some other folks may be able to verify, the issues are:
  - Webcam passthrough not working (mic and sound is fine otherwise): I have gstreamer debug logs if needed, it appears to be a mismatch of the kind of stream my webcam can provide and what the dcvvclient is expecting
  - Audio passthrough not working when connected to a bluetooth audio device: It appears to play for a half second before going silent
  - I would generally also like some more folks to test for their own use cases. I use this software for a somewhat limited subset of interactions, certainly some workflows I'm not using

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/412817
base-commit: ea0057cc9fa818ee66b850887e119db2a1b9a313
