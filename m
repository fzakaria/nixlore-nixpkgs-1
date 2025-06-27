From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: refactor part of __init__.py code in services.py
Date: Fri, 27 Jun 2025 10:38:48 +0000
Message-ID: <420352.c3012548799@nixpkgs.nixlore.dev>
In-Reply-To: <420352@nixpkgs.nixlore.dev>
References: <420352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420352#issuecomment-3012548799
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my friend have the same issue
```
>           raise AssertionError(msg)
E           AssertionError: Expected 'execve' to not have been called. Called 1 times.
E           Calls: [call(PosixPath('/path/bin/nixos-rebuild'), ['/path/bin/nixos-rebuild-ng', 'switch', '--flake'], {'_NIXOS_REBUILD_REEXEC': '1'})].

/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/unittest/mock.py:940: AssertionError
=========================== short test summary info ============================
FAILED tests/test_main.py::test_reexec - AssertionError: Expected 'execve' to not have been called. Called 1 times.
Calls: [call(PosixPath('/path/bin/nixos-rebuild'), ['/path/bin/nixos-rebuild-ng', 'switch', '--no-flake'], {'_NIXOS_REBUILD_REEXEC': '1'})].
FAILED tests/test_main.py::test_reexec_flake - AssertionError: Expected 'execve' to not have been called. Called 1 times.
Calls: [call(PosixPath('/path/bin/nixos-rebuild'), ['/path/bin/nixos-rebuild-ng', 'switch', '--flake'], {'_NIXOS_REBUILD_REEXEC': '1'})].
========================= 2 failed, 44 passed in 0.84s =========================

```
