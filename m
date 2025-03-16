From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel_7: aarch64-darwin build broken with enableNixHacks, necessary for buildBazelPackage
Date: Sun, 16 Mar 2025 14:13:34 +0000
Message-ID: <390395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390395
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

On 9ea8b8558b06d3f26ae135078efa534f319db478,
```
❯ nix-build -E 'with import <nixpkgs> {}; bazel_7.override { enableNixHacks = true; }'
...
ERROR: no such package '@@bazel_tools~xcode_configure_extension~local_config_xcode//': BUILD file not found in directory '' of external repository @@bazel_tools~xcode_configure_extension~local_config_xcode. Add a BUILD file to a directory to mark it as a package.
ERROR: /private/tmp/nix-build-bazel-7.4.1.drv-0/bazel_bwZHPRsM/out/external/bazel_tools/tools/cpp/BUILD:125:6: no such package '@@bazel_tools~xcode_configure_extension~local_config_xcode//': BUILD file not found in directory '' of external repository @@bazel_tools~xcode_configure_extension~local_config_xcode. Add a BUILD file to a directory to mark it as a package. and referenced by '@@bazel_tools//tools/cpp:host_xcodes'
ERROR: Analysis of target '//src:bazel_nojdk' failed; build aborted: Analysis failed
INFO: Elapsed time: 5.087s, Critical Path: 0.02s
INFO: 1 process: 1 internal.
ERROR: Build did NOT complete successfully
FAILED: 

ERROR: Could not build Bazel
```
Full log: https://gist.github.com/samuela/b0eadb6fc95508f51efd0aaeb4b3e590

Note that this build is necessary for a version of bazel to be usable by `buildBazelPackage` due to https://github.com/NixOS/nixpkgs/blob/f24a24b224695efc08ab1d1091e8c30bae55b441/pkgs/build-support/build-bazel-package/default.nix#L213

### Steps to reproduce

`nix-build -E 'with import <nixpkgs> {}; bazel_7.override { enableNixHacks = true; }'`

### Expected behaviour

successful build

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(samuelainsworth): `"darwin, home-manager, nixpkgs-23.11pre511546.844ffa82bbe2"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/samuelainsworth/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@mboes @uri-canva @cbley @olebedev @groodt @aherrmann @ylecornec

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390395
