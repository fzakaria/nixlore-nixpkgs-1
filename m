From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-24.11 iteration 2 - 2024-12-31
Date: Sun, 05 Jan 2025 06:01:47 +0000
Message-ID: <369690.c2571514079@nixpkgs.nixlore.dev>
In-Reply-To: <369690@nixpkgs.nixlore.dev>
References: <369690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369690#issuecomment-2571514079
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And firefox ([hydra job](https://hydra.nixos.org/job/nixpkgs/staging-next-24.11/firefox-unwrapped.x86_64-linux)) is broken:

```
$ nix-build -A firefox
[...]
ValueError: '/nix/store/kjgslpdqchx1sm7a5h9xibi5rrqcqfnl-python3-3.12.8/lib/python3.12/site-packages' is not in the subpath of '/build/mozbuild/srcdirs/firefox-133.0.3-f240b8fc8904/_virtualenvs/build'

  File "/build/firefox-133.0.3/python/mozbuild/mozbuild/build_commands.py", line 255, in configure
    return driver.configure(
           ^^^^^^^^^^^^^^^^^
  File "/build/firefox-133.0.3/python/mozbuild/mozbuild/controller/building.py", line 1620, in configure
    build_site.ensure()
  File "/build/firefox-133.0.3/python/mach/mach/site.py", line 563, in ensure
    result = self._up_to_date()
             ^^^^^^^^^^^^^^^^^^
  File "/build/firefox-133.0.3/python/mach/mach/site.py", line 800, in _up_to_date
    pthfile_lines = self._pthfile_lines()
                    ^^^^^^^^^^^^^^^^^^^^^
  File "/build/firefox-133.0.3/python/mach/mach/site.py", line 790, in _pthfile_lines
    _deprioritize_venv_packages(self._virtualenv, self._populate_virtualenv)
  File "/build/firefox-133.0.3/python/mach/mach/site.py", line 1244, in _deprioritize_venv_packages
    for site_packages_dir in virtualenv.site_packages_dirs()
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/firefox-133.0.3/python/mach/mach/site.py", line 853, in site_packages_dirs
    platlib = self.resolve_sysconfig_packages_path("platlib")
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/firefox-133.0.3/python/mach/mach/site.py", line 843, in resolve_sysconfig_packages_path
    relative_path = path.relative_to(data_path)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kjgslpdqchx1sm7a5h9xibi5rrqcqfnl-python3-3.12.8/lib/python3.12/pathlib.py", line 682, in relative_to
    raise ValueError(f"{str(self)!r} is not in the subpath of {str(other)!r}")
error: builder for '/nix/store/yfvy7ymbj6qyvdf5s7dwf8pindxihcbw-firefox-unwrapped-133.0.3.drv' failed with exit code 1;
       last 10 log lines:
       >     for site_packages_dir in virtualenv.site_packages_dirs()
       >                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/firefox-133.0.3/python/mach/mach/site.py", line 853, in site_packages_dirs
       >     platlib = self.resolve_sysconfig_packages_path("platlib")
       >               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/firefox-133.0.3/python/mach/mach/site.py", line 843, in resolve_sysconfig_packages_path
       >     relative_path = path.relative_to(data_path)
       >                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/kjgslpdqchx1sm7a5h9xibi5rrqcqfnl-python3-3.12.8/lib/python3.12/pathlib.py", line 682, in relative_to
       >     raise ValueError(f"{str(self)!r} is not in the subpath of {str(other)!r}")
       For full logs, run 'nix-store -l /nix/store/yfvy7ymbj6qyvdf5s7dwf8pindxihcbw-firefox-unwrapped-133.0.3.drv'.
error: 1 dependencies of derivation '/nix/store/m0drvawpx9922aqcla2vavx67q66ywai-firefox-133.0.3.drv' failed to build
```

UPDATE: Fixed since https://github.com/NixOS/nixpkgs/pull/369690/commits/fa0d5a32dcff0a4be785f55dbdbe528234be384e. Thanks @mweinelt!
