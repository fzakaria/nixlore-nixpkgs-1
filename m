From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: refactor part of __init__.py code in services.py
Date: Fri, 27 Jun 2025 10:32:16 +0000
Message-ID: <420352.c3012530119@nixpkgs.nixlore.dev>
In-Reply-To: <420352@nixpkgs.nixlore.dev>
References: <420352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420352#issuecomment-3012530119
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> note: keeping build directory '/tmp/nix-build-nixos-rebuild-ng-0.0.0.drv-2/build'
> error: builder for '/nix/store/14zfvl7024w9rdrnybv87m4aibjv9xw6-nixos-rebuild-ng-0.0.0.drv' failed with exit code 1;
>        last 25 log lines:
>        >
>        > tests/test_main.py:193:
>        > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
>        >
>        > self = <MagicMock name='execve' spec='builtin_function_or_method' id='140737316029168'>
>        >
>        >     def assert_not_called(self):
>        >         """assert that the mock was never called.
>        >         """
>        >         if self.call_count != 0:
>        >             msg = ("Expected '%s' to not have been called. Called %s times.%s"
>        >                    % (self._mock_name or 'mock',
>        >                       self.call_count,
>        >                       self._calls_repr()))
>        > >           raise AssertionError(msg)
>        > E           AssertionError: Expected 'execve' to not have been called. Called 1 times.
>        > E           Calls: [call(PosixPath('/path/bin/nixos-rebuild'), ['/path/bin/nixos-rebuild-ng', 'switch', '--flake'], {'_NIXOS_REBUILD_REEXEC': '1'})].
>        >
>        > /nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/unittest/mock.py:940: AssertionError
>        > =========================== short test summary info ============================
>        > FAILED tests/test_main.py::test_reexec - AssertionError: Expected 'execve' to not have been called. Called 1 times.
>        > Calls: [call(PosixPath('/path/bin/nixos-rebuild'), ['/path/bin/nixos-rebuild-ng', 'switch', '--no-flake'], {'_NIXOS_REBUILD_REEXEC': '1'})].
>        > FAILED tests/test_main.py::test_reexec_flake - AssertionError: Expected 'execve' to not have been called. Called 1 times.
>        > Calls: [call(PosixPath('/path/bin/nixos-rebuild'), ['/path/bin/nixos-rebuild-ng', 'switch', '--flake'], {'_NIXOS_REBUILD_REEXEC': '1'})].
>        > ========================= 2 failed, 44 passed in 0.22s =========================
>        For full logs, run:
>          nix log /nix/store/14zfvl7024w9rdrnybv87m4aibjv9xw6-nixos-rebuild-ng-0.0.0.drv
> error: 1 dependencies of derivation '/nix/store/l7wkc7ml9l6iyq9nay29amys2rprblg1-system-path.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/fppqjx4zlzwap2cvrg459jyihm0z4ask-X-Restart-Triggers-polkit.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/0gp3fln7y6wvmx5nnn1fbmjvc8qvnlqj-dbus-1.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/ahs96mrq5vkx3yb91akabpwx0xj8x6a2-unit-accounts-daemon.service.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/a2yqb8bpl22qlagkv33mjzrl2mn2gi7q-X-Restart-Triggers-dbus.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/ym1wh3r073wygvx13c50rbmc4qgfgpzl-unit-polkit.service.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/7qsac6macs5nzf9p8a78gl348hz0gck1-unit-dbus.service.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/g9xj7zngx3nzhhmzg19y9pq69iv0gcg9-unit-dbus.service.drv' failed to build
> error: 3 dependencies of derivation '/nix/store/j6h2qg9pz8nb9hgzw8fx9qs209kfb0yj-system-units.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/hr5gfy9ln3nb45yfns7gl4qjy8acsqdj-user-units.drv' failed to build
> error: 4 dependencies of derivation '/nix/store/82hyxyr52n32qrkyq7617wqpidpbnpbz-etc.drv' failed to build
> error: 2 dependencies of derivation '/nix/store/bffmjrjgi0ghxkl9h5s9j201rkl8yw78-nixos-system-a7-25.11.20250627.6822ebb.drv' failed to build
> Traceback (most recent call last):
>   File "/nix/store/wpm7irxv9jc3x6mjraz9yhzbjz6lz7zd-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 578, in main
>     execute(sys.argv)
>     ~~~~~~~^^^^^^^^^^
>   File "/nix/store/wpm7irxv9jc3x6mjraz9yhzbjz6lz7zd-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 454, in execute
>     path_to_config = nix.build_flake(
>         attr,
>     ...<2 lines>...
>         | {"no_link": no_link, "dry_run": dry_run},
>     )
>   File "/nix/store/wpm7irxv9jc3x6mjraz9yhzbjz6lz7zd-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/nix.py", line 88, in build_flake
>     r = run_wrapper(run_args, stdout=PIPE)
>   File "/nix/store/wpm7irxv9jc3x6mjraz9yhzbjz6lz7zd-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/process.py", line 137, in run_wrapper
>     r = subprocess.run(
>         run_args,
>     ...<7 lines>...
>         **kwargs,
>     )
>   File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/subprocess.py", line 577, in run
>     raise CalledProcessError(retcode, process.args,
>                              output=stdout, stderr=stderr)
> subprocess.CalledProcessError: Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', 'git+file:///home/spiage/repos/spiage/nixos-config#nixosConfigurations."a7".config.system.build.toplevel', '-v', '--keep-going', '--keep-failed']' returned non-zero exit status 1.
> ```
Interesting, I can't reproduce this issue at all.

How are you triggering this build?
