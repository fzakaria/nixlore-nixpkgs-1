From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.noisereduce: init at 3.0.2
Date: Wed, 27 Nov 2024 13:32:20 +0000
Message-ID: <359500.c2503888983@nixpkgs.nixlore.dev>
In-Reply-To: <359500@nixpkgs.nixlore.dev>
References: <359500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359500#issuecomment-2503888983
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff
Upstream tests does not assert anything. Also adding pytest to nativeCheckInputs runs nothing.

I have tried to manually run the tests:
```nix
checkPhase = ''
  ${python3.interpreter} ./test_reduction.py
  ${python3.interpreter} ./test_environment.py
'';
```
But it spitted out a numpy error:
```
error: builder for '/nix/store/2pycxzfi9683a3aczzq3cdvvc3bdm0iq-python3.11-noisereduce-3.0.2.drv' failed with exit code 1;
       last 25 log lines:
       >     https://numpy.org/devdocs/user/troubleshooting-importerror.html
       >
       > Please note and check the following:
       >
       >   * The Python version is: Python3.12 from "/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/bin/python3.12"
       >   * The NumPy version is: "1.26.4"
       >
       > and make sure that they are the versions you expect.
       > Please carefully study the documentation linked above for further help.
       >
       > Original error was: No module named 'numpy.core._multiarray_umath'
       >
       >
       > The above exception was the direct cause of the following exception:
       >
       > Traceback (most recent call last):
       >   File "/build/source/./test_reduction.py", line 1, in <module>
       >     from scipy.io import wavfile
       >   File "/nix/store/0z1hpjr0zia6j7jfvqnarl29xds1vyk2-python3.11-scipy-1.14.1/lib/python3.11/site-packages/scipy/__init__.py", line 47, in <module>
       >     from numpy import __version__ as __numpy_version__
       >   File "/nix/store/8wjbya484hndj9vwlpkklnja6bi1f0ng-python3.11-numpy-1.26.4/lib/python3.11/site-packages/numpy/__init__.py", line 135, in <module>
       >     raise ImportError(msg) from e
       > ImportError: Error importing numpy: you should not try to import numpy from
       >         its source directory; please exit the numpy source tree, and relaunch
       >         your python interpreter from there.
       For full logs, run 'nix log /nix/store/2pycxzfi9683a3aczzq3cdvvc3bdm0iq-python3.11-noisereduce-3.0.2.drv'.
error: 1 dependencies of derivation '/nix/store/1ppiwhf2a3mfh6qb8wp1h8vz5vkwny76-review-shell.drv' failed to build
```
