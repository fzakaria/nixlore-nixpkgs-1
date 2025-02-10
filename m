From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: jemalloc
Date: Mon, 10 Feb 2025 09:57:03 +0000
Message-ID: <380852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380852
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

852ff1d9e153d8875a83602e03fdef8a63f0ecf8

### Introduction

Building jemalloc multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

This is particularly relevant because jemalloc ends up in the minimal installation ISO.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A jemalloc && nix-build '<nixpkgs>' -A jemalloc --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#jemalloc && nix build nixpkgs#jemalloc --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A jemalloc)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#jemalloc)
```
### Diffoscope log

https://reproducible.nixos.org/nixos-iso-minimal-runtime/diff/5ea01c29ae595c8f9b70c61b5a76efb748420f6b6e5ab6feae91a71ad6f8cf4f-a96165486c0b286597838b945d594693ad4ec66316250dc7584e84ab32069177.html

### Notify maintainers

jemalloc is currently unmaintained.

Perhaps a maintainer of a package that depends on jemalloc would like to maintain jemalloc? @globin, @Rucadi @tobim @veprbl @cpcloud @mmahut @figsoda @isabelroses @niklaskorz @sigma @Yureien @luftmensch-luftmensch @dywedir @Ma27 @zowoq @matthiasbeyer @abbradar @pierreis @emilazy @techknowlogick @dasJ @Conni2461 @helsinki-Jo @leenaars @pstn @pimeys @feathecutie @markuskowa @c0bw3b @symphorien @lukegb @yuyuyureka @berdario @adevress @magenbluten @avnik @fpletz @nlewo @GaetanLepage @kupac @Hasnep @dlip @getchoo  (wow, quite a list! hope I didn't over-ping)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380852
