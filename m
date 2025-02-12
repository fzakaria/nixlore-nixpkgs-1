From: "mbainter" <mbainter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pmd: the new major versions (7.x) have broken automatic updates
Date: Wed, 12 Feb 2025 16:32:41 +0000
Message-ID: <381499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381499
X-GitHub-Login: mbainter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Nixpkgs is stuck on the latest version of the 6.x tree because of changes to the packaging, as [discussed in the discourse](https://discourse.nixos.org/t/cant-load-new-version-of-package-found-in-github/59911/2).

The key changes in view are:

1. The binary distribution filename has changed from `pmd-bin-<version>` to `pmd-dist-<version>`
2. The contents of the zipfile are still under `pmd-bin-<version>`
3. The shell script has changed from `bin/run.sh` to `bin/pmd`

This is causing automatic updates for this package to fail.

### Steps to reproduce

Fairly self-explanatory.  `nix search nixpkgs pmd` will show 6.55 as the latest release.

### Expected behaviour

PMD 7.x releases should be available in unstable.

### Screenshots

See the [discourse thread](https://discourse.nixos.org/t/cant-load-new-version-of-package-found-in-github/59911/10) for examples

### Relevant log output
```console

```
### Additional context

Note: I'm not a user of this, I'm just crafting a bug report based on the discourse thread.

However, I think this gets us most of the way there:
```diff
@@ -9,11 +9,11 @@

 stdenv.mkDerivation rec {
   pname = "pmd";
-  version = "6.55.0";
+  version = "7.10.0";

   src = fetchurl {
-    url = "https://github.com/pmd/pmd/releases/download/pmd_releases/${version}/pmd-bin-${version}.zip";
-    hash = "sha256-Iaz5bUPLQNWRyszMHCCmb8eW6t32nqYYEllER7rHoR0=";
+    url = "https://github.com/pmd/pmd/releases/download/pmd_releases/${version}/pmd-dist-${version}.zip";
+    hash = "sha256-1fswy3xi5av0b1h2wm8x5mmaplz29d40m56mxvvqczp8vccnnryd";
   };

   nativeBuildInputs = [
@@ -27,7 +27,7 @@
   installPhase = ''
     runHook preInstall

-    install -Dm755 bin/run.sh $out/libexec/pmd
+    install -Dm755 bin/pmd $out/libexec/pmd
     install -Dm644 lib/*.jar -t $out/lib/pmd

     wrapProgram $out/libexec/pmd \
```
### System metadata

Not technically relevant here, but:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 24.05 (Uakari), 24.05.20241230.b134951`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/lv9bmgm6v1wc3fiz00v29gi4rk13ja6l-source`

### Notify maintainers

There are no maintainers for this package apparently.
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
GitHub: https://github.com/NixOS/nixpkgs/issues/381499
