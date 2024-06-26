From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.28 -> 0.4.32
Date: Wed, 26 Jun 2024 20:46:03 +0000
Message-ID: <318995.c2192599582@nixpkgs.nixlore.dev>
In-Reply-To: <318995@nixpkgs.nixlore.dev>
References: <318995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318995#issuecomment-2192599582
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like it has just run out of disk space, eg `write (No space left on device)`

I'm afraid that there is a real issue unfortunately:
```
Analyzing: 2 targets (45 packages loaded, 225 targets configured)
INFO: Repository pypi_build instantiated at:
  /build/source/WORKSPACE:30:13: in <toplevel>
  /build/output/external/pypi/requirements.bzl:49:20: in install_deps
Repository rule whl_library defined at:
  /build/output/external/rules_python/python/pip_install/pip_repository.bzl:697:30: in <toplevel>
ERROR: An error occurred during the fetch of repository 'pypi_build':
   Traceback (most recent call last):
        File "/build/output/external/rules_python/python/pip_install/pip_repository.bzl", line 596, column 13, in _whl_library_impl
                fail("whl_library %s failed: %s (%s) error code: '%s'" % (rctx.attr.name, result.stdout, result.stderr, result.return_code))
Error in fail: whl_library pypi_build failed:  (src/main/tools/process-wrapper-legacy.cc:80: "execvp(/build/output/external/python_x86_64-unknown-linux-gnu/bin/python3, ...)": No su>
) error code: '1'
ERROR: /build/source/WORKSPACE:30:13: fetching whl_library rule //external:pypi_build: Traceback (most recent call last):
        File "/build/output/external/rules_python/python/pip_install/pip_repository.bzl", line 596, column 13, in _whl_library_impl
                fail("whl_library %s failed: %s (%s) error code: '%s'" % (rctx.attr.name, result.stdout, result.stderr, result.return_code))
Error in fail: whl_library pypi_build failed:  (src/main/tools/process-wrapper-legacy.cc:80: "execvp(/build/output/external/python_x86_64-unknown-linux-gnu/bin/python3, ...)": No su>
) error code: '1'
ERROR: /build/source/jaxlib/tools/BUILD.bazel:25:10: //jaxlib/tools:build_wheel depends on @pypi_build//:pkg in repository @pypi_build which failed to fetch. no such package '@pypi_>
) error code: '1'
ERROR: Analysis of target '//jaxlib/tools:build_wheel' failed; build aborted: Analysis failed
INFO: Elapsed time: 39.451s
INFO: 0 processes.
FAILED: Build did NOT complete successfully (45 packages loaded, 225 targets configured)
```
