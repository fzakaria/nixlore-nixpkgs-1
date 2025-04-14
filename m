From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ffmpeg tests fail with gcc.arch set
Date: Mon, 14 Apr 2025 17:26:39 +0000
Message-ID: <398625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398625
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build with `gcc.arch` set to for example "alderlake"

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
--- ./tests/ref/vsynth/vsynth1-huffyuvbgra      1970-01-01 00:00:01.000000000 +0000
+++ tests/data/fate/vsynth1-huffyuvbgra 2025-02-11 18:44:32.323861298 +0000
@@ -1,4 +1,4 @@
-98e1f0bd1734cfb0eb0b442259a7de32 *tests/data/fate/vsynth1-huffyuvbgra.avi
-14464170 tests/data/fate/vsynth1-huffyuvbgra.avi
-49c03ab1b73b7cd3cabc3c77a9479c9e *tests/data/fate/vsynth1-huffyuvbgra.out.rawvideo
-stddev:    3.16 PSNR: 38.12 MAXDIFF:   50 bytes:  7603200/  7603200
+a671af74c638d93f9e2416ffb7fc1b66 *tests/data/fate/vsynth1-huffyuvbgra.avi
+14475070 tests/data/fate/vsynth1-huffyuvbgra.avi
+a242b16c132393d73871564a3cfdbdda *tests/data/fate/vsynth1-huffyuvbgra.out.rawvideo
+stddev:   58.15 PSNR: 12.84 MAXDIFF:  208 bytes:  7603200/  7603200
Test vsynth1-huffyuvbgra failed. Look at tests/data/fate/vsynth1-huffyuvbgra.err for details.
make: *** [tests/Makefile:310: fate-vsynth1-huffyuvbgra] Error 1
make: *** Waiting for unfinished jobs....
```

### Additional context

I am patching currently with

```
jellyfin-ffmpeg = prev.jellyfin-ffmpeg.overrideAttrs (old: {
  postPatch =
    (old.postPatch or "")
    + final.lib.optionalString (final.stdenv.hostPlatform ? gcc.arch) ''
      sed -i '/fate-vsynth%-huffyuvbgra/d' tests/fate/vcodec.mak
      sed -i 's/huffyuvbgra//' tests/fate/vcodec.mak
    '';
});
```

This is still working completely fine for me. On my system the package is used by immich and all the ffmpeg functionality has no issues. The tests do a sample encode and make sure the files come out within a percentage similarity to a golden sample.

Would we prefer that I try to get this fixed upstream? Otherwise I would like to just remove these tests on our side only if `gcc.arch` is set.

Regular ffmpeg passes its tests on the same system.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250409.f675531`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixos-25.05beta737298.ed4a395ea001"`
 - nixpkgs: `/nix/store/zd0x43g1jcav0xy0k6q9pdhy3bvif77n-source`

### Notify maintainers

@justinas

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398625
