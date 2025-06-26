From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: calibre
Date: Thu, 26 Jun 2025 17:48:27 +0000
Message-ID: <420293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420293
X-GitHub-Login: stevenroose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

Add calibre package through home-manager. It looks like a missing dependency?

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
In file included from /build/calibre-8.1.1/src/calibre/headless/headless_integration.cpp:2:
/build/calibre-8.1.1/src/calibre/headless/headless_integration.h:6:10: fatal error: QtGui/private/qgenericunixservices_p.h: No such file or directory
    6 | #include <QtGui/private/qgenericunixservices_p.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from /build/calibre-8.1.1/src/calibre/headless/headless_backingstore.cpp:2:
/build/calibre-8.1.1/src/calibre/headless/headless_integration.h:6:10: fatal error: QtGui/private/qgenericunixservices_p.h: No such file or directory
    6 | #include <QtGui/private/qgenericunixservices_p.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/headless.dir/build.make:121: CMakeFiles/headless.dir/headless_integration.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/headless.dir/build.make:107: CMakeFiles/headless.dir/headless_backingstore.cpp.o] Error 1
In file included from /build/calibre-8.1.1/src/calibre/headless/main.cpp:2:
/build/calibre-8.1.1/src/calibre/headless/headless_integration.h:6:10: fatal error: QtGui/private/qgenericunixservices_p.h: No such file or directory
    6 | #include <QtGui/private/qgenericunixservices_p.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/headless.dir/build.make:93: CMakeFiles/headless.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:90: CMakeFiles/headless.dir/all] Error 2
make: *** [Makefile:91: all] Error 2
Error while executing: make -j16

Traceback (most recent call last):
  File "/build/calibre-8.1.1/setup.py", line 131, in <module>
    sys.exit(main())
             ^^^^^^
  File "/build/calibre-8.1.1/setup.py", line 116, in main
    command.run_all(opts)
  File "/build/calibre-8.1.1/setup/__init__.py", line 239, in run_all
    self.run_cmd(self, opts)
  File "/build/calibre-8.1.1/setup/__init__.py", line 229, in run_cmd
    self.run_cmd(scmd, opts)
  File "/build/calibre-8.1.1/setup/__init__.py", line 233, in run_cmd
    cmd.run(opts)
  File "/build/calibre-8.1.1/setup/build.py", line 510, in run
    self.build_headless()
  File "/build/calibre-8.1.1/setup/build.py", line 663, in build_headless
    self.check_call([self.env.make] + [f'-j{cpu_count or 1}'])
  File "/build/calibre-8.1.1/setup/build.py", line 621, in check_call
    subprocess.check_call(*args, **kwargs)
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/subprocess.py", line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['make', '-j16']' returned non-zero exit status 2.
```
### Additional context

[calibre-error.log](https://github.com/user-attachments/files/20930831/calibre-error.log)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.92, NixOS, 24.11 (Vicuna), 24.11.718610.8eb3b6a2366a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/home/steven/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@pSub

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420293
