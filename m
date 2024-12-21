From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: application bundles and frameworks are not stripped
Date: Sat, 21 Dec 2024 17:39:52 +0000
Message-ID: <367169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367169
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The strip setup hook lists the following default paths:

https://github.com/NixOS/nixpkgs/blob/77ad252ba29818bc4d8ad7d7da4389af74e89db9/pkgs/build-support/setup-hooks/strip.sh#L24-L28

Darwin packages use two additionals paths, `Applications` and `Library/Frameworks`, to store bundles. These bundles may contain their own binaries and do not necessarily symlink to `bin` or `lib`. Not stripping them effectively results in apple-sdks (and potentially other build-time dependencies) being considered runtime dependencies of these app bundles and frameworks because of the missing debug strips.

Note: It is possible to set `stripDebugList = [ "Applications" ];` (or other combinations) as a per-package workaround until setup-hooks defaults have been adapted.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Build a darwin package containing an app bundle in `$out/Applications`, such as `zed-editor`
2. Check runtime dependencies using `nix-store -qR $APP_BUNDLE_PATH`
3. Search for `apple-sdk`
4. Use `nix why-depends --precise $APP_BUNDLE_PATH $APPLE_SDK_PATH` to see what causes the dependency, e.g.
  ```
  /nix/store/nxs6ixfhj54k3fbs9nf29afycqsnx0db-zed-editor-0.165.4
  └───Applications/Zed.app/Contents/MacOS/zed: …/../common/scanner.h./nix/store/1z32yhnd7pzx1gyb7qaf5axdvfx0630g-apple-sdk-15.0/Platforms/MacOSX…
      → /nix/store/1z32yhnd7pzx1gyb7qaf5axdvfx0630g-apple-sdk-15.0
  ```
Running strip on the `Applications/Zed.app/Contents/MacOS/zed` binary removes this dependency.

## Expected behavior

Setup hooks should strip binaries in `Applications` and `Library/Frameworks` by default.

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/45bzbkwnyb6nikgc7jkrn7vjibhy4xhk-source`

## Notify maintainers

@NixOS/darwin-core

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367169
