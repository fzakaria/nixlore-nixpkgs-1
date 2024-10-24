From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-mono: build from source
Date: Thu, 24 Oct 2024 00:38:49 +0000
Message-ID: <349612.c2433934003@nixpkgs.nixlore.dev>
In-Reply-To: <349612@nixpkgs.nixlore.dev>
References: <349612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349612#issuecomment-2433934003
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure if you've  already investigated but noting here in case not / for others:

build log on aarch64-darwin:
`NIXPKGS_ALLOW_BROKEN=1 nix build 'github:thecaralice/nixpkgs/jbmono-src#jetbrains-mono' --impure`
```
error: builder for '/nix/store/cfx2drcj9b4bbrz8v867nl9n3imn22qh-python3.12-jaraco-path-3.7.1.drv' failed with exit code 1;
       last 25 log lines:
       > running install
       > running install_lib
       > creating build/bdist.macosx-11.0-arm64
       > creating build/bdist.macosx-11.0-arm64/wheel
       > creating build/bdist.macosx-11.0-arm64/wheel/jaraco
       > copying build/lib/jaraco/path.py -> build/bdist.macosx-11.0-arm64/wheel/jaraco
       > running install_egg_info
       > Copying jaraco.path.egg-info to build/bdist.macosx-11.0-arm64/wheel/jaraco.path-3.7.1-py3.12.egg-info
       > running install_scripts
       > creating build/bdist.macosx-11.0-arm64/wheel/jaraco.path-3.7.1.dist-info/WHEEL
       > creating '/private/tmp/nix-build-python3.12-jaraco-path-3.7.1.drv-0/source/dist/.tmp-mv6havsw/jaraco.path-3.7.1-py3-none-any.whl' and adding 'build/bdist.macosx-11.0-arm64/wheel' to it
       > adding 'jaraco/path.py'
       > adding 'jaraco.path-3.7.1.dist-info/LICENSE'
       > adding 'jaraco.path-3.7.1.dist-info/METADATA'
       > adding 'jaraco.path-3.7.1.dist-info/WHEEL'
       > adding 'jaraco.path-3.7.1.dist-info/top_level.txt'
       > adding 'jaraco.path-3.7.1.dist-info/RECORD'
       > removing build/bdist.macosx-11.0-arm64/wheel
       > Successfully built jaraco.path-3.7.1-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for jaraco.path-3.7.1-py3-none-any.whl
       >   - pyobjc not installed
       For full logs, run 'nix log /nix/store/cfx2drcj9b4bbrz8v867nl9n3imn22qh-python3.12-jaraco-path-3.7.1.drv'.
error: 1 dependencies of derivation '/nix/store/55bhrrahbp582xn6nrpx4iygss70frna-python3.12-distutils-72.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vmgx9z1kp5d2k4rw5j5r834aqigw7wzl-python3.12-cffsubr-0.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pfj03nm4rb5x5fc87dlmcy9lazz1v8vr-python3.12-ttfautohint-py-0.5.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i3jsparrpfanpwb7i3l3ipy88n4mj5fc-python3.12-gftools-0.9.71.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y8mz86gdkwvi2a0sh9l07gfmy76541xy-jetbrains-mono-2.304.drv' failed to build
```

root issue seems to be that `jaraco-path` is broken on darwin due to the missing `pyobjc` dependency, with an open issue here: https://github.com/NixOS/nixpkgs/issues/346003 and open pr for `pyobjc` here: https://github.com/NixOS/nixpkgs/pull/336801

once pyobjc is in, [distutils](https://github.com/NixOS/nixpkgs/blob/ece68644a3ad42e195e5c7fdff9779b206be51cd/pkgs/development/python-modules/distutils/default.nix#L4) should work on darwin, and then maybe it works?

on linux looks good :+1:
