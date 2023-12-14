From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] waagent: cleanups
Date: Thu, 14 Dec 2023 18:02:49 +0000
Message-ID: <274220.c1856337906@nixpkgs.nixlore.dev>
In-Reply-To: <274220@nixpkgs.nixlore.dev>
References: <274220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274220#issuecomment-1856337906
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream `setup.py` includes a custom `install` command to install binaries and udev rules to system path
https://github.com/Azure/WALinuxAgent/blob/28345a55f9b21dae89472111635fd6e41809d958/setup.py#L343

The custom `install` command does not support wheel format and it is supposed to be triggered by `python setup.py install`, not `pip install`, according to https://github.com/Azure/WALinuxAgent/blob/28345a55f9b21dae89472111635fd6e41809d958/README.md#installation

However, `buildPythonPackage` and `buildPythonApplication` would by default create a wheel via [`python setup.py bdist_wheel`](https://github.com/NixOS/nixpkgs/blob/55520e0602239cf57799cc5eebcac2712b5728eb/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh#L20C51-L20C62) and then install it via [`pip install`](https://github.com/NixOS/nixpkgs/blob/55520e0602239cf57799cc5eebcac2712b5728eb/pkgs/development/interpreters/python/hooks/pip-install-hook.sh#L14), which skips the custom `install` command. As a result, the binaries and udev rules are included in the wheel's site-package path unexpectedly.

I wonder if we could call `setup.py install --prefix` in `postInstall` like what we did for other packages that customize setuptools' `install` command like https://github.com/NixOS/nixpkgs/blob/55520e0602239cf57799cc5eebcac2712b5728eb/pkgs/tools/audio/tts/default.nix#L108
