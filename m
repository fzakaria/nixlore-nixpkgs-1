From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: fix build issue introduced by texinfo 7.1 update
Date: Wed, 17 Jul 2024 10:47:24 +0000
Message-ID: <326249.c2233007399@nixpkgs.nixlore.dev>
In-Reply-To: <326249@nixpkgs.nixlore.dev>
References: <326249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326249#issuecomment-2233007399
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


---

### In Brief

> [!IMPORTANT]
Updating Texinfo from 7.0.3 to Texinfo 7.1 breaks `ffmpeg_4` build.

### In Detail

The following steps were done on the nix-community builder `build01` in order to pinpoint whether refactoring (0626ef812400f2653a56674d293e4749a7dddc8c) or updating (e6f90729d2a9cef030b48b58fad9180b134d2796) texinfo broke the `ffmpeg_4` build:

* Checkout 53873ee6c5f9 (ℹ️ This is a commit on `master` in order to keep build times somewhat reasonable)
  `git switch --detach 53873ee6c5f9`
* Build `ffmpeg_4` to ensure it builds successfully as expected using `texinfo` which uses Texinfo 7.0.3:
  `nix build .#ffmpeg_4`
  ✓ Succeeds
  ```sh
  % ls -lsa result-bin/bin/
  total 419
    1 dr-xr-xr-x 2 root root      5 Jan  1  1970 .
    1 dr-xr-xr-x 3 root root      3 Jan  1  1970 ..
  197 -r-xr-xr-x 2 root root 317864 Jan  1  1970 ffmpeg
  105 -r-xr-xr-x 2 root root 165320 Jan  1  1970 ffplay
  117 -r-xr-xr-x 2 root root 198304 Jan  1  1970 ffprobe
  % ./result-bin/bin/ffmpeg -version | head -2
  ffmpeg version 4.4.4 Copyright (c) 2000-2023 the FFmpeg developers
  built with gcc 13.3.0 (GCC)
  ```
* Create `pkgs/development/tools/misc/texinfo/7.1.nix`:
  ```sh
  cat << EOF >pkgs/development/tools/misc/texinfo/7.1.nix
  import ./common.nix {
    version = "7.1";
    sha256 = "sha256-3u7J8Z8VngRv34rSIjGYGAbawzLMNy8cdjUErYKzCVM=";
  }
  EOF
  git add -N pkgs/development/tools/misc/texinfo/7.1.nix
  ```
* Change `texinfo7` package to use Texinfo 7.1
  `sed -i '' -e 's@texinfo/7.0.nix@texinfo/7.1.nix@' pkgs/top-level/all-packages.nix`
  `git diff````diff
  diff --git a/pkgs/development/tools/misc/texinfo/7.1.nix b/pkgs/development/tools/misc/texinfo/7.1.nix
  new file mode 100644
  index 000000000000..dff284eca89b
  --- /dev/null
  +++ b/pkgs/development/tools/misc/texinfo/7.1.nix
  @@ -0,0 +1,4 @@
  +import ./common.nix {
  +  version = "7.1";
  +  sha256 = "sha256-3u7J8Z8VngRv34rSIjGYGAbawzLMNy8cdjUErYKzCVM=";
  +}
  diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
  index 5fbca08484c9..a0530d14e118 100644
  --- a/pkgs/top-level/all-packages.nix
  +++ b/pkgs/top-level/all-packages.nix
  @@ -19473 +19473 @@ with pkgs;
  -  texinfo7 = callPackage ../development/tools/misc/texinfo/7.0.nix { };
  +  texinfo7 = callPackage ../development/tools/misc/texinfo/7.1.nix { };
  ```
* Build `ffmpeg_4` to test whether it builds successfully using `texinfo` which now uses Texinfo 7.1:
  `nix build .#ffmpeg_4`
  ✗ Fails with test time out from umockdev-0.18.2
* Build `ffmpeg_4` again:
  `nix build .#ffmpeg_4`
  ✗ Fails with `> makeinfo: error parsing ./doc/t2h.pm: Undefined subroutine &Texinfo::Config::set_from_init_file called at ./doc/t2h.pm line 24.`
> [!IMPORTANT]
This indicates that updating Texinfo from 7.0.3 to 7.1 breaks the `ffmpeg_4` build.
* Apply changes propsed in the PR locally:
  `curl -sL https://github.com/NixOS/nixpkgs/pull/326249.patch | patch -p1`
  `git diff pkgs/development/libraries````diff
  diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
  index 6d54d63c6ca8..30b43227489e 100644
  --- a/pkgs/development/libraries/ffmpeg/generic.nix
  +++ b/pkgs/development/libraries/ffmpeg/generic.nix
  @@ -1 +1 @@
  -{ lib, stdenv, buildPackages, removeReferencesTo, addOpenGLRunpath, pkg-config, perl, texinfo, yasm
  +{ lib, stdenv, buildPackages, removeReferencesTo, addOpenGLRunpath, pkg-config, perl, texinfo, texinfo6, yasm
  @@ -754 +754,3 @@ stdenv.mkDerivation (finalAttrs: {
  -  nativeBuildInputs = [ removeReferencesTo addOpenGLRunpath perl pkg-config texinfo yasm ]
  +  nativeBuildInputs = [ removeReferencesTo addOpenGLRunpath perl pkg-config yasm ]
  + # Texinfo version 7 introduced breaking changes, which older versions of ffmpeg do not handle.
  +  ++ (if versionOlder version "5" then [ texinfo6 ] else [ texinfo ])
  ```
* Build `ffmpeg_4` to test whether it builds successfully using `texinfo` which now uses Texinfo 7.1 _and_ the fix proposed here:
  `nix build .#ffmpeg_4`
  ✓ Succeeds
  ```sh
  % ls -lsa result-bin/bin/
  total 419
    1 dr-xr-xr-x 2 root root      5 Jan  1  1970 .
    1 dr-xr-xr-x 3 root root      3 Jan  1  1970 ..
  197 -r-xr-xr-x 2 root root 317864 Jan  1  1970 ffmpeg
  105 -r-xr-xr-x 2 root root 165320 Jan  1  1970 ffplay
  117 -r-xr-xr-x 2 root root 198304 Jan  1  1970 ffprobe
  % ./result-bin/bin/ffmpeg -version | head -2
  ffmpeg version 4.4.4 Copyright (c) 2000-2023 the FFmpeg developers
  built with gcc 13.3.0 (GCC)
  ```
> [!IMPORTANT]
This shows that the changes proposed in this PR fix the `ffmpeg_4` build issues.

* Are the steps shown above correct or have I overlooked something that skews the results?
* Is there any additional "proof" apart from the writeup above that I can offer (.drv or .log files) that would help folks verify the claims made here?
* Would folks prefer if other approaches are presented, e.g. add texinfo 7.1 package, but keep `texinfo7` at Texinfo 7.0.3 or try to understand `ffmpeg_4` documentation build process and provide a patch to address the Texinfo 7.1 issue?

@alyssais with the information presented above are you on board with keeping the texinfo package refactoring changes and address the `ffmpeg_4` build issues as proposed in this PR?

@Atemu with the findings above are you alright with this draft PR being promoted to a proper PR?
