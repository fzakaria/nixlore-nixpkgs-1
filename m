From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] waagent: cleanups
Date: Thu, 14 Dec 2023 18:23:47 +0000
Message-ID: <274220.c1856365813@nixpkgs.nixlore.dev>
In-Reply-To: <274220@nixpkgs.nixlore.dev>
References: <274220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274220#issuecomment-1856365813
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upstream `setup.py` includes a custom `install` command to install binaries and udev rules to system path https://github.com/Azure/WALinuxAgent/blob/28345a55f9b21dae89472111635fd6e41809d958/setup.py#L343
> 
> The custom `install` command does not support PEP 517 and it is supposed to be triggered by `python setup.py install`, not `pip wheel`, according to https://github.com/Azure/WALinuxAgent/blob/28345a55f9b21dae89472111635fd6e41809d958/README.md#installation
> 
> However, `buildPythonPackage` and `buildPythonApplication` would create a wheel via `pip wheel`, which skips the custom `install` command. As a result, the binaries and udev rules are included in the wheel's site-package path unexpectedly.
> 
> I wonder if we could call `setup.py install --prefix` in `postInstall` like what we did for other PEP 517 incompatible packages like
> 
> https://github.com/NixOS/nixpkgs/blob/55520e0602239cf57799cc5eebcac2712b5728eb/pkgs/tools/audio/tts/default.nix#L108

I tried setting `format = "other"`, adding `python.setuptools` to `nativeBuildInputs` and using a custom `installPhase`:

```
 installPhase = ''
   runHook preInstall
   ${python.pythonOnBuildForHost.interpreter} setup.py install --skip-build --prefix=$out
   wrapPythonPrograms
   runHook postInstall
 '';
```

However, `install_data` tried to create `/usr`:

```
       > running install_data
       > creating /nix/store/prcq7gskwcr74hk5qhb43ffjzldwivqk-waagent-2.8.0.11
       > creating /usr
       > error: could not create '/usr': Permission denied
```

I'd like to keep using the small fixup phase, we can still improve it in a followup PR.
