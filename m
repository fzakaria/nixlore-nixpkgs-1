From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: gettext
Date: Mon, 10 Feb 2025 10:07:20 +0000
Message-ID: <380856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380856
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

852ff1d9e153d8875a83602e03fdef8a63f0ecf8

### Introduction

Building gettext multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A gettext && nix-build '<nixpkgs>' -A gettext --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#gettext && nix build nixpkgs#gettext --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A gettext)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#gettext)
```
### Diffoscope log
```console
r48y0ydp5f92if0ribjln4hcg2jkqif5-gettext-0.22.5/A/share/gettext/archive.dir.tar.xz vs.
r48y0ydp5f92if0ribjln4hcg2jkqif5-gettext-0.22.5/B/share/gettext/archive.dir.tar.xz
3.22 KB
archive.dir.tar
3.19 KB
file list
Offset 3752, 17 lines modified	Offset 3752, 17 lines modified
3752 	-rw-r--r--···0·root·········(0)·root·········(0)····15479·2024-02-21·12:36:50.000000·gettext-0.22.5/m4/gettext.m4	3752 	-rw-r--r--···0·root·········(0)·root·········(0)····15479·2024-02-21·12:36:50.000000·gettext-0.22.5/m4/gettext.m4
3753 	-rw-r--r--···0·root·········(0)·root·········(0)····35740·2024-02-21·12:36:50.000000·gettext-0.22.5/m4/lib-link.m4	3753 	-rw-r--r--···0·root·········(0)·root·········(0)····35740·2024-02-21·12:36:50.000000·gettext-0.22.5/m4/lib-link.m4
3754 	-rw-r--r--···0·root·········(0)·root·········(0)·····9681·2024-02-21·12:36:50.000000·gettext-0.22.5/m4/iconv.m4	3754 	-rw-r--r--···0·root·········(0)·root·········(0)·····9681·2024-02-21·12:36:50.000000·gettext-0.22.5/m4/iconv.m4
3755 	-rw-r--r--···0·root·········(0)·root·········(0)·····1234·2024-02-21·12:36:50.000000·gettext-0.22.5/m4/nls.m4	3755 	-rw-r--r--···0·root·········(0)·root·········(0)·····1234·2024-02-21·12:36:50.000000·gettext-0.22.5/m4/nls.m4
3756 	-rw-r--r--···0·root·········(0)·root·········(0)·····5384·2024-02-21·12:36:50.000000·gettext-0.22.5/m4/lib-ld.m4	3756 	-rw-r--r--···0·root·········(0)·root·········(0)·····5384·2024-02-21·12:36:50.000000·gettext-0.22.5/m4/lib-ld.m4
3757 	-rw-r--r--···0·root·········(0)·root·········(0)····17132·2024-02-21·12:36:50.000000·gettext-0.22.5/m4/host-cpu-c-abi.m4	3757 	-rw-r--r--···0·root·········(0)·root·········(0)····17132·2024-02-21·12:36:50.000000·gettext-0.22.5/m4/host-cpu-c-abi.m4
3758 	-rw-r--r--···0·root·········(0)·root·········(0)·····3089·2024-02-21·12:36:50.000000·gettext-0.22.5/m4/progtest.m4	3758 	-rw-r--r--···0·root·········(0)·root·········(0)·····3089·2024-02-21·12:36:50.000000·gettext-0.22.5/m4/progtest.m4
3759 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-01-27·09:01:33.000000·gettext-0.18.3/m4/extern-inline.m4	3759 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-02-08·23:02:54.000000·gettext-0.18.3/m4/extern-inline.m4
3760 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-01-27·09:01:33.000000·gettext-0.19/m4/extern-inline.m4	3760 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-02-08·23:02:54.000000·gettext-0.19/m4/extern-inline.m4
3761 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-01-27·09:01:33.000000·gettext-0.19.1/m4/extern-inline.m4	3761 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-02-08·23:02:54.000000·gettext-0.19.1/m4/extern-inline.m4
3762 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-01-27·09:01:33.000000·gettext-0.19.2/m4/extern-inline.m4	3762 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-02-08·23:02:54.000000·gettext-0.19.2/m4/extern-inline.m4
3763 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-01-27·09:01:33.000000·gettext-0.19.3/m4/extern-inline.m4	3763 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-02-08·23:02:54.000000·gettext-0.19.3/m4/extern-inline.m4
3764 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-01-27·09:01:33.000000·gettext-0.19.4/m4/extern-inline.m4	3764 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-02-08·23:02:54.000000·gettext-0.19.4/m4/extern-inline.m4
3765 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-01-27·09:01:33.000000·gettext-0.19.5/m4/extern-inline.m4	3765 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-02-08·23:02:54.000000·gettext-0.19.5/m4/extern-inline.m4
3766 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-01-27·09:01:33.000000·gettext-0.19.6/m4/extern-inline.m4	3766 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-02-08·23:02:54.000000·gettext-0.19.6/m4/extern-inline.m4
3767 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-01-27·09:01:33.000000·gettext-0.19.7/m4/extern-inline.m4	3767 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-02-08·23:02:54.000000·gettext-0.19.7/m4/extern-inline.m4
3768 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-01-27·09:01:33.000000·gettext-0.19.8/m4/extern-inline.m4	3768 	-rw-r--r--···0·nixbld····(1000)·nixbld·····(100)·····5690·2025-02-08·23:02:54.000000·gettext-0.19.8/m4/extern-inline.m4
```
### Notify maintainers

@zimbatm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/380856
