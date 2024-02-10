From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gdcm with Swig update to 4.2.1
Date: Sat, 10 Feb 2024 21:47:53 +0000
Message-ID: <287880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287880
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Include the changes from #277049 in your test branch
2. `nix build nixpkgs-dev#python310Packages.gdcm`

### Build log
```
  Traceback (most recent call last):
    File "/tmp/nix-build-gdcm-3.0.23.drv-0/source/Testing/Source/MediaStorageAndFileFormat/Python/TestUIDGenerator.py", line 26, in <module>
      gdcm.UIDGenerator_SetRoot( MY_ROOT )
  AttributeError: module 'gdcm' has no attribute 'UIDGenerator_SetRoot'

  CMake Error at TestUIDGeneratorPython.cmake:30 (message):
    1
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@tfmoraes, any idea how to resolve this issue? Is it something specific to nixpkgs or something that upstream needs to address and the test should be disabled for the time being? E.g.:
```diff
diff --git a/pkgs/development/libraries/gdcm/default.nix b/pkgs/development/libraries/gdcm/default.nix
index 9d6db6fca684..d60c8fba8497 100644
--- a/pkgs/development/libraries/gdcm/default.nix
+++ b/pkgs/development/libraries/gdcm/default.nix
@@ -76,6 +76,8 @@ stdenv.mkDerivation rec {
     "TestSCUValidation"
     # errors because 3 classes not wrapped:
     "TestWrapPython"
+  ] ++ lib.optionals (swig4.version >= "4.2.0") [
+    "TestUIDGeneratorPython"
   ] ++ lib.optionals (stdenv.isAarch64 && stdenv.isLinux) [
     "TestRescaler2"
   ];

```
### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.3.0, macOS 14.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287880
