From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glasgow: 0-unstable-2025-01-26 -> 0-unstable-2025-07-28
Date: Tue, 22 Jul 2025 09:40:55 +0000
Message-ID: <382355.c3101901788@nixpkgs.nixlore.dev>
In-Reply-To: <382355@nixpkgs.nixlore.dev>
References: <382355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382355#issuecomment-3101901788
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version of glasgow in nixpkgs started to fail to build for me:

```
======================================================================
ERROR: test_build (glasgow.applet.video.rgb_input.test.VideoRGBInputAppletTestCase.test_build)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/software/glasgow/applet/video/rgb_input/test.py", line 8, in test_build
    self.assertBuilds(args=["--pins-r", "0:4", "--pins-g", "5:9", "--pins-b", "10:14",
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                            "--pin-dck", "15", "--columns", "160", "--rows", "144",
                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                            "--vblank", "960e-6"])
                            ^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/software/glasgow/applet/__init__.py", line 286, in assertBuilds
    target.build_plan().get_bitstream()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/build/source/software/glasgow/target/hardware.py", line 241, in get_bitstream
    bitstream_data, stdout_data = self.execute(debug=debug)
                                  ~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/build/source/software/glasgow/target/hardware.py", line 193, in execute
    raise GatewareBuildError(
        f"gateware build failed with exit code {proc.returncode}; "
        f"re-run `glasgow` without `-q` to view build log")
glasgow.gateware.GatewareBuildError: gateware build failed with exit code 1; re-run `glasgow` without `-q` to view build log

----------------------------------------------------------------------
Ran 263 tests in 207.986s

FAILED (errors=1, skipped=6)
```

@thoughtpolice, considering https://github.com/GlasgowEmbedded/glasgow/commits/main/'s activity, is there a reasonable commit to pick for a refreshed bump PR?
