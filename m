From: "MacDefender" <MacDefender@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qmltestrunner: After update of flake.lock from April 06 to April 17 the QT6 build fails
Date: Tue, 22 Apr 2025 15:30:12 +0000
Message-ID: <400872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400872
X-GitHub-Login: MacDefender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After updateing my flake.lock file from the April 06 version to the current April 17 commit a new macOS SDK is displayed and some packages like emacs 30.1 are rebuild. At the end of this rebuild in one oft the last steps there is an error listed below forcing me to go back to the older nixpkgs commit.

### Steps to reproduce

Just a nix flake update and switch to use the current flake without changing anything else since April 06

### Expected behaviour

A normal rebuild using the latest nixpkgs without an error

### Screenshots

_No response_

### Relevant log output

```console
[3759/3770] Linking CXX executable bin/qmlls
[3760/3770] Linking CXX executable bin/qml
[3761/3770] Linking CXX executable bin/qmltestrunner
FAILED: bin/qmltestrunner
: && /nix/store/xpja3ad45p55aryvgng6g9grp8yivvsd-clang-wrapper-19.1.7/bin/clang++ -DNDEBUG -O2 -isysroot /nix/store/xcdw6pklsxplnqlq560bgrbkcvmd1xl3-apple-sdk-15.2/Platforms/MacOSX.platf>
libc++abi: terminating due to uncaught exception of type std::runtime_error: file is already signed. pass -f to sign regardless.
/bin/sh: line 1: 74359 Abort trap: 6           codesign --sign - --entitlements /nix/store/alic6ng5gxrqhfnglcvczb5zvd5y6pjz-qtbase-6.9.0/lib/cmake/Qt6/macos/test.entitlements.plist /nix/>
...
> [3767/3770] Building CXX object tools/qmlplugindump/CMakeFiles/qmlplugindump.dir/main.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/hfzwn8mxkhxzk1nhwbmk5byxvqa88j5s-qtdeclarative-6.9.0.drv
error: 1 dependencies of derivation '/nix/store/85jbx8vvsa45i7r0h8snksbaljddfdr1-qttools-6.9.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x782mzgcqzjd57dsrn24wipf5hagfl9p-qalculate-qt-5.5.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5zdbkmm6mmpvym8rshvkrpcp5bgh2lby-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g005sw3xahdrlz3yq1pf44ypkibm36yg-darwin-system-25.05.43975d7.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.3.1) 2.28.1`
 - nixpkgs: `/nix/store/ninkaf94v6231yv0pyx401zfsw8pkxxx-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/400872
