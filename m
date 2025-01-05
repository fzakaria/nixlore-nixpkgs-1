From: "bvnierop" <bvnierop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pypy derivations produce broken python installation for x86_64-linux
Date: Sun, 05 Jan 2025 11:45:32 +0000
Message-ID: <280855.c2571597086@nixpkgs.nixlore.dev>
In-Reply-To: <280855@nixpkgs.nixlore.dev>
References: <280855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280855#issuecomment-2571597086
X-GitHub-Login: bvnierop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this as well on Ubuntu 24.04:
```
12:41:05$ cat flake.nix 
{
  description = "foo";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/release-24.11";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = [
            pkgs.python310
            pkgs.pypy310
          ];
        };
      }
    );
}
```
```
12:44:43$ pypy3 -m sysconfig
Platform: "linux-x86_64"
Python version: "3.10"
Current installation scheme: "posix_prefix"

Traceback (most recent call last):
  File "/nix/store/y3qq860m77cb9ykcz08cxavfv4k437ky-pypy3.10-7.3.12/pypy3.10-c/lib-python/3/runpy.py", line 199, in _run_module_as_main
    return _run_code(code, main_globals, None,
  File "/nix/store/y3qq860m77cb9ykcz08cxavfv4k437ky-pypy3.10-7.3.12/pypy3.10-c/lib-python/3/runpy.py", line 86, in _run_code
    exec(code, run_globals)
  File "/nix/store/y3qq860m77cb9ykcz08cxavfv4k437ky-pypy3.10-7.3.12/pypy3.10-c/lib-python/3/sysconfig.py", line 832, in <module>
    _main()
  File "/nix/store/y3qq860m77cb9ykcz08cxavfv4k437ky-pypy3.10-7.3.12/pypy3.10-c/lib-python/3/sysconfig.py", line 826, in _main
    _print_dict('Paths', get_paths())
                         ^^^^^^^^^^^
  File "/nix/store/y3qq860m77cb9ykcz08cxavfv4k437ky-pypy3.10-7.3.12/pypy3.10-c/lib-python/3/sysconfig.py", line 586, in get_paths
    return _expand_vars(scheme, vars)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/y3qq860m77cb9ykcz08cxavfv4k437ky-pypy3.10-7.3.12/pypy3.10-c/lib-python/3/sysconfig.py", line 225, in _expand_vars
    _extend_dict(vars, get_config_vars())
                       ^^^^^^^^^^^^^^^^^
  File "/nix/store/y3qq860m77cb9ykcz08cxavfv4k437ky-pypy3.10-7.3.12/pypy3.10-c/lib-python/3/sysconfig.py", line 642, in get_config_vars
    _init_posix(_CONFIG_VARS)
  File "/nix/store/y3qq860m77cb9ykcz08cxavfv4k437ky-pypy3.10-7.3.12/pypy3.10-c/lib-python/3/sysconfig.py", line 498, in _init_posix
    _temp = __import__(name, globals(), locals(), ['build_time_vars'], 0)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named '_sysconfigdata__linux_x86_64-linux-gnu'

```
```
12:43:37$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-51-generic, Ubuntu, 24.04.1 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
