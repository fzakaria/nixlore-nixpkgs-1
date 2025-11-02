From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gpac: add ffmpeg support & refactor
Date: Sun, 02 Nov 2025 23:54:47 +0000
Message-ID: <424904.rc2485095781@nixpkgs.nixlore.dev>
In-Reply-To: <424904.patch.62d9589af359@nixpkgs.nixlore.dev>
References: <424904@nixpkgs.nixlore.dev> <424904.patch.62d9589af359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424904#discussion_r2485095781
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpac/package.nix b/pkgs/by-name/gp/gpac/package.nix
> @@ -5,35 +5,97 @@
> [...]
> +      }
> +    else
> +      fetchFromGitHub {
> +        owner = "gpac";
> +        repo = "gpac";
> +        rev = "v${version}";
> +        hash = "sha256-RADDqc5RxNV2EfRTzJP/yz66p0riyn81zvwU3r9xncM=";
> +      };

Two things:
* We generally prefer using `finalAttrs` over using `rec` when practical.
* This pull request should set up automatic updates, so you get pull requests (which you will be able to merge!) when both the stable and nightly packages update.

Setting up the updater is a little involved because of the two versions, so I did it (and the first one) for you:

```suggestion
let
  stable = rec {
    version = "2.4.0"; # See below TODO.
    src = fetchFromGitHub {
      owner = "gpac";
      repo = "gpac";
      rev = "v${version}";
      hash = "sha256-RADDqc5RxNV2EfRTzJP/yz66p0riyn81zvwU3r9xncM=";
    };
    updateScript = gitUpdater {
      odd-unstable = true;
      rev-prefix = "v";
      ignoredVersions = "^(abi|test)";
    };
  } // {
    # ffmpeg 7.0.2 works, but 7.1.1 (which is packaged in nixpkgs) doesn't
    # because v2.4.0 of this package relies on internal private ffmpeg fields.
    # TODO: remove this, and switch to simply using ffmpeg-headless,
    #       when updating stable to 2.6
    ffmpeg-headless = ffmpeg-headless.override {
      version = "7.0.2";
      hash = "sha256-6bcTxMt0rH/Nso3X7zhrFNkkmWYtxsbUqVQKh25R1Fs=";
    };
  };

  unstable = {
    version = "2.4-unstable-2025-10-26";
    src = fetchFromGitHub {
      owner = "gpac";
      repo = "gpac";
      rev = "e1a54e81b3befba2b0bffd1d4c1cf50da516c5f3";
      hash = "sha256-jSMBPuWPmTDCebImdmAcCZl0hEQpJK4QMNGcEXgs3A4=";
    };
    updateScript = unstableGitUpdater {
      tagFormat = "v*";
      tagPrefix = "v";
    };
    inherit ffmpeg-headless;
  };

  channelToUse = if releaseChannel == "unstable" then unstable else stable;
in
stdenv.mkDerivation (finalAttrs: {
  pname = "gpac";
  inherit (channelToUse) version src;
```
