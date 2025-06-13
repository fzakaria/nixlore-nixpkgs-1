From: "jonathan-prout" <jonathan-prout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tsduck: Build fail on aarch64 darwin due to localhost test
Date: Fri, 13 Jun 2025 16:06:45 +0000
Message-ID: <416484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416484
X-GitHub-Login: jonathan-prout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Hi i'm having an issue building tsduck, setting the sandbox to relaxed or false doesn't help. Hosts file seems correct on my machine. Build succeeds if I skip the tests, though.

### Steps to reproduce

nix build nixpkgs#tsduck

### Expected behaviour

should build and provide `tsanalyze`executable

### Screenshots

_No response_

### Relevant log output
```console
nix develop
error: builder for '/nix/store/gmfhrw8rqx64sr8lf7h6sf2csxqw2ad1-tsduck-3.40-4165.drv' failed with exit code 2;
       last 25 log lines:
       >   [LD] /private/tmp/nix-build-tsduck-3.40-4165.drv-0/source/bin/release-arm-mac/tsnet
       >   [LD] /private/tmp/nix-build-tsduck-3.40-4165.drv-0/source/bin/release-arm-mac/tsmux
       >   [LD] /private/tmp/nix-build-tsduck-3.40-4165.drv-0/source/bin/release-arm-mac/tsprofiling
       >   [GEN] tsduck.tables.model.xml
       > buildPhase completed in 19 minutes 6 seconds
       > Running phase: checkPhase
       > check flags: -j14 SHELL=/nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37/bin/bash CXXFLAGS_NO_WARNINGS=-Wno-deprecated-declarations NODEKTEC=1 NOGITHUB=1 NOHIDES=1 NOPCSC=1 NOVATEK=1 SYSPREFIX=/ SYSROOT=/nix/store/4as4hdy1rvv6bsp6pzkllw7iy0brarlr-tsduck-3.40-4165 VERBOSE=y test
       > \
       > TSPLUGINS_PATH=/private/tmp/nix-build-tsduck-3.40-4165.drv-0/source/bin/release-arm-mac LD_LIBRARY_PATH=/private/tmp/nix-build-tsduck-3.40-4165.drv-0/source/bin/release-arm-mac \
       > TS_CURL_RETRY="RETRY=5,INTERVAL=100,HOST=tsduck.io" \
       > /private/tmp/nix-build-tsduck-3.40-4165.drv-0/source/bin/release-arm-mac/utest
       > * Error: localhost: nodename nor servname provided, or not known
       > * Error: no IP address found for localhost
       >
       > *** NetworkingTest::LocalHost, assertion failure, utestNetworking.cpp, line 200
       > condition: a1.resolve(u"localhost", CERR, ts::IP::v4)
       >
       > *** ThreadTest::MutexTimeout, weak assumption failure, utestThread.cpp, line 275
       > condition: ts::Time::CurrentUTC() < dueTime2
       >
       > *** FAILURES (1 tests FAILED, 646 passed, 1 assertions FAILED, 31923 passed, 1 weak assumptions failed)
       >
       > make[2]: *** [Makefile:45: test-shared] Error 1
       > make[1]: *** [Makefile:42: test] Error 2
       > make: *** [Makefile:29: test] Error 2
       For full logs, run 'nix log /nix/store/gmfhrw8rqx64sr8lf7h6sf2csxqw2ad1-tsduck-3.40-4165.drv'.
error (ignored): error: cannot unlink '"/private/tmp/nix-build-gst-plugins-rs-0.14.0-alpha.1.drv-0/source/build/target/aarch64-apple-darwin/release/deps"': Directory not empty
error: 1 dependencies of derivation '/nix/store/m1gf7hay88x1g9fkqw0diq8818cajil3-nix-shell-env.drv' failed to build
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/wkgc8lipv8rppr3s1ip3wa69n4pcsv5w-source`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@siriobalmelli

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416484
