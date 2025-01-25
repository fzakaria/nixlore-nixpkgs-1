From: "victorhooi" <victorhooi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: urh
Date: Sat, 25 Jan 2025 23:10:48 +0000
Message-ID: <371164.c2614130200@nixpkgs.nixlore.dev>
In-Reply-To: <371164@nixpkgs.nixlore.dev>
References: <371164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371164#issuecomment-2614130200
X-GitHub-Login: victorhooi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still seeing this as well =(.
```
❯ nix run ./#build-switch
warning: Git tree '/Users/foobar/nixos-config' is dirty
Running build-switch for aarch64-darwin
Starting build...
warning: Git tree '/Users/foobar/nixos-config' is dirty
error: builder for '/nix/store/bxy857w5hvplglii7ryqj2rikcwi7bdl-urh-2.9.8.drv' failed with exit code 1;
       last 25 log lines:
       >   File "/nix/store/xch4sx19ibdl7gl9wwya4xa0gsm92d59-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/setuptools/__init__.py", line 89, in _install_setup_requires
       >     _fetch_build_eggs(dist)
       >   File "/nix/store/xch4sx19ibdl7gl9wwya4xa0gsm92d59-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/setuptools/__init__.py", line 94, in _fetch_build_eggs
       >     dist.fetch_build_eggs(dist.setup_requires)
       >   File "/nix/store/xch4sx19ibdl7gl9wwya4xa0gsm92d59-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/setuptools/dist.py", line 664, in fetch_build_eggs
       >     return _fetch_build_eggs(self, requires)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/xch4sx19ibdl7gl9wwya4xa0gsm92d59-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/setuptools/installer.py", line 40, in _fetch_build_eggs
       >     resolved_dists = pkg_resources.working_set.resolve(
       >                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/xch4sx19ibdl7gl9wwya4xa0gsm92d59-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/pkg_resources/__init__.py", line 897, in resolve
       >     dist = self._resolve_dist(
       >            ^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/xch4sx19ibdl7gl9wwya4xa0gsm92d59-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/pkg_resources/__init__.py", line 933, in _resolve_dist
       >     dist = best[req.key] = env.best_match(
       >                            ^^^^^^^^^^^^^^^
       >   File "/nix/store/xch4sx19ibdl7gl9wwya4xa0gsm92d59-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/pkg_resources/__init__.py", line 1271, in best_match
       >     return self.obtain(req, installer)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/xch4sx19ibdl7gl9wwya4xa0gsm92d59-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/pkg_resources/__init__.py", line 1307, in obtain
       >     return installer(requirement) if installer else None
       >            ^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/xch4sx19ibdl7gl9wwya4xa0gsm92d59-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/setuptools/installer.py", line 105, in _fetch_build_egg_no_warn
       >     raise DistutilsError(str(e)) from e
       > distutils.errors.DistutilsError: Command '['/nix/store/ffxlyz7jrxxyxg70cn3h961lr91lan2j-python3-3.12.8/bin/python3.12', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/private/tmp/nix-build-urh-2.9.8.drv-0/tmpmdlvw1xq', '--quiet', 'numpy<2.0.0']' returned non-zero exit status 1.
       For full logs, run 'nix log /nix/store/bxy857w5hvplglii7ryqj2rikcwi7bdl-urh-2.9.8.drv'.
error: 1 dependencies of derivation '/nix/store/00vwzq6l5q4vkgbyp6awc0xjb6zxps3g-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3vqyb5h0345kcdkxc7zw8l76j86nva0d-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jgr83xaz8hn6plfwxmirip68nsn25m02-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iij727in30d7nh3mlxnfhn897ndq8n98-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7gh4qsk12ihdrilhy2kz17p1k4nbq7dk-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gjap1m952lghkrqq0r3wzmymr0msrzll-urh-2.9.8-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5lrhj6g788vgzipgkr8m0vi1i6wxbzkq-darwin-system-25.05.65cc1fa.drv' failed to build
```
There is an upstream issue about adding numpy 2 support:

https://github.com/jopohl/urh/issues/1149

but apparently there's still issues there.
