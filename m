From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresql: build fails in check step due to tzinfo newer than testdata calibration
Date: Wed, 28 May 2025 12:09:54 +0000
Message-ID: <411722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411722
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

On Linux, nixpkgs appears to be prone to the same bug Debian reported in https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1093414 -- build fails due to an 8-second offset applied to Asia/Manila. Quoting from their bug report:

> The testsuite failure is trigger by minor changes of historical data on the Asia/Manila timezone. More precisely the LMT time used before 6th September 1899 was refined and adjusted by +8 seconds, causing a mismatch with postgresql-17 testsuite expectations.

Using `nix-build --keep-failed /nix/store/krf3ql0h93aa45qs4fsmrwz4h7agg70g-postgresql-17.2.drv` to inspect the `regression.diffs` file left in the source tree shows the following:

```patch
diff -U3 /build/postgresql-17.2/src/test/regress/expected/timestamptz.out /build/postgresql-17.2/src/test/regress/results/timestamptz.out
--- /build/postgresql-17.2/src/test/regress/expected/timestamptz.out    2024-11-18 20:32:12.000000000 +0000
+++ /build/postgresql-17.2/src/test/regress/results/timestamptz.out     2025-05-28 11:49:21.392362071 +0000
@@ -2391,7 +2391,7 @@
 SELECT make_timestamptz(1846, 12, 10, 0, 0, 0, 'Asia/Manila') AT TIME ZONE 'UTC';
          timezone
 --------------------------
- Wed Dec 09 15:56:00 1846
+ Wed Dec 09 15:56:08 1846
 (1 row)

 SELECT make_timestamptz(1881, 12, 10, 0, 0, 0, 'Europe/Paris') AT TIME ZONE 'UTC';
```

This has reportedly been fixed upstream in postgresql 17.3, so we could either patch the testdata to update expectations, or bump the point release.

### Steps to reproduce

1. Attempt to build postgresql for aarch64_linux from nixpkgs commit 11cb3517b3af6af300dd6c055aeda73c9bf52c48.
2. Observe that the build did not succeed.

### Expected behaviour

The package should build successfully.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"aarch64-linux"`
 - host os: `Linux 6.14.0, NixOS, 25.05 (Warbler), 25.05.20250330.52faf48`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/9qd2bi98nh9yd4axm9zr16zln01w62q3-source`

### Notify maintainers

@thoughtpolice @Ma27 @wolfgangwalther 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/411722
