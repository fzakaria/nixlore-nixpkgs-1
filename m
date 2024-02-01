From: "saaperezru" <saaperezru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python310Packages.debugpy
Date: Thu, 01 Feb 2024 00:36:40 +0000
Message-ID: <285393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285393
X-GitHub-Login: saaperezru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Run `nix-shell -p python310Packages.debugpy`

### Build log

```
Running phase: installPhase
Executing pypaInstallPhase
*** Error compiling '/nix/store/g1ia17mcp79fzqq8iamm07x5z1aqlrzy-python3.10-debugpy-1.8.0/lib/python3.10/site-packages/debugpy/_vendored/pydevd/tests_python/resources/_debugger_case_scoped_stepping_target_async.py'...
  File "/nix/store/g1ia17mcp79fzqq8iamm07x5z1aqlrzy-python3.10-debugpy-1.8.0/lib/python3.10/site-packages/debugpy/_vendored/pydevd/tests_python/resources/_debugger_case_scoped_stepping_target_async.py", line 5
    await asyncio.sleep(.01)
    ^^^^^^^^^^^^^^^^^^^^^^^^
SyntaxError: 'await' outside function

rootdir: /build/source
configfile: pytest.ini
testpaths: tests
plugins: timeout-2.2.0, xdist-3.5.0
8 workers [1216 items] m
........................................................................ [  5%]
........................................................................ [ 11%]
........................................................................ [ 17%]

```
Then it gets stuck.

### Additional context

This started happening a week ago, and seems like it could be related to this:

https://github.com/microsoft/debugpy/issues/1490

### Notify maintainers

@kira-bruneau
@SuperSandro2000

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.9-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.1
 ````

Also reported in 
https://github.com/nix-community/home-manager/issues/4977

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285393
