From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.matplotlib: 3.8.4 -> 3.9.0
Date: Mon, 10 Jun 2024 20:22:36 +0000
Message-ID: <316041.c2159216527@nixpkgs.nixlore.dev>
In-Reply-To: <316041@nixpkgs.nixlore.dev>
References: <316041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316041#issuecomment-2159216527
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64-darwin build and tests CI job is green :) However for aarch64-linux there is a single test failure (from `matplotlib.passthru.tests.withOutdatedFreetype`):
```
=================================== FAILURES ===================================
_________________________ test_preset_clip_paths[png] __________________________

args = ()
kwds = {'extension': 'png', 'request': <FixtureRequest for <Function test_preset_clip_paths[png]>>}

    @wraps(func)
    def inner(*args, **kwds):
        with self._recreate_cm():
>           return func(*args, **kwds)
E           matplotlib.testing.exceptions.ImageComparisonFailure: images not close (RMS 0.015):
E               result_images/test_axes/preset_clip_paths.png
E               result_images/test_axes/preset_clip_paths-expected.png
E               result_images/test_axes/preset_clip_paths-failed-diff.png

../czlizmr5dmpxi7ysqknxys82776hldgk-python3-3.11.9/lib/python3.11/contextlib.py:81: ImageComparisonFailure
```
It would have been interesting to inspect the diff, but I suppose we don't have anybody with an aarch64-darwin machine to do it for us. We also can't submit a bug report upstream about it due to this - they would probably want the images we generated.

In a dilemma whether to submit a PR to `staging` or to `staging-next` (https://github.com/NixOS/nixpkgs/pull/316075) .
