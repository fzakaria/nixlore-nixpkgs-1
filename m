From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rospkg: init at 1.6.0
Date: Fri, 07 Nov 2025 09:06:41 +0000
Message-ID: <401730.rc2502222461@nixpkgs.nixlore.dev>
In-Reply-To: <401730.rc2217352103@nixpkgs.nixlore.dev>
References: <401730@nixpkgs.nixlore.dev> <401730.rc2217352103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401730#discussion_r2502222461
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rospkg/setup-hook.sh b/pkgs/development/python-modules/rospkg/setup-hook.sh
> @@ -0,0 +1 @@
> +export ROS_OS_OVERRIDE=nixos

this got me the following:
```sh
warning: Git tree '/home/ulysses/projects/nix/nixpkgs' is dirty
error: Cannot build '/nix/store/5n9bk8ncdjipxp1daks1ivwzfldys5ac-python3.13-rospkg-1.6.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/9axp5k8d0x5vw7xdwbkcjwivjxrync4d-python3.13-rospkg-1.6.0
         /nix/store/asd5rqdwd4banrhpm189nmi68bilbkbw-python3.13-rospkg-1.6.0-dist
       Last 25 log lines:
       > E         + TrueOs
       >
       > test/test_rospkg_os_detect.py:544: AssertionError
       > ____________________________ test_OsDetect_nomatch _____________________________
       >
       >     def test_OsDetect_nomatch():
       >         from rospkg.os_detect import OsDetect, OsNotDetected
       >         detect = OsDetect([('Dummy', FalseOs())])
       >         assert isinstance(detect.get_detector('Dummy'), FalseOs)
       >         try:
       >             detect.get_name()
       > >           assert False
       > E           assert False
       >
       > test/test_rospkg_os_detect.py:590: AssertionError
       > =============================== warnings summary ===============================
       > test/test_rospkg_os_detect.py::test_osx
       >   /nix/store/9axp5k8d0x5vw7xdwbkcjwivjxrync4d-python3.13-rospkg-1.6.0/lib/python3.13/site-packages/rospkg/os_detect.py:351: DeprecationWarning: distutils Version classes are deprecated. Use packaging.version instead.
       >     ver = distutils.version.StrictVersion(version).version
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED test/test_rospkg_os_detect.py::test_OsDetect_single - AssertionError: assert 'TrueOs' == 'nixos'
       > FAILED test/test_rospkg_os_detect.py::test_OsDetect_nomatch - assert False
       > =================== 2 failed, 92 passed, 1 warning in 1.68s ====================
       For full logs, run:
         nix log /nix/store/5n9bk8ncdjipxp1daks1ivwzfldys5ac-python3.13-rospkg-1.6.0.drv
```
