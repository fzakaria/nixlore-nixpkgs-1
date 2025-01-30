From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Thu, 30 Jan 2025 20:31:21 +0000
Message-ID: <359496.c2625516020@nixpkgs.nixlore.dev>
In-Reply-To: <359496@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#issuecomment-2625516020
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what I can see in the logs, there's a problem in `fonttools_script.py`:
>
> ```shell
>        >   File "/private/tmp/nix-build-notonoto-0.0.3.drv-0/source/fonttools_script.py", line 10, in <module>
>        >     from fontTools import merge, ttLib, ttx
>        > ModuleNotFoundError: No module named 'fontTools'
> ```
>
> There's also a problem with `fontmake`:
>
> ```shell
>        > =========================== short test summary info ============================
>        > FAILED tests/test_main.py::test_main_designspace_v5_builds_STAT - assert ['<Version va...wght"/>', ...] == ['<Version va...wght"/>', ...]
>        > ============= 1 failed, 78 passed, 6 skipped, 4 warnings in 5.39s ==============
>        For full logs, run 'nix log /nix/store/6f2dg18swfj5h8ps996h6ai6v586xbxd-python3.12-fontmake-3.9.0.drv'.
> ```
>
> I'm investigating the `fontmake` problem.

I know what the issue is with the other packages and have fixes for them, the problem is that the fonts build just fine locally and if I move `fonttools` to `nativeBuildInputs` it fails.
