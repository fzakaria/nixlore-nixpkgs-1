From: "zvolin" <zvolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swiftpm: swift-test errors with libIndexStore.so cannot open shared object file
Date: Thu, 06 Feb 2025 16:13:50 +0000
Message-ID: <379859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379859
X-GitHub-Login: zvolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Hey, I'm trying to use nix to develop swift programs, however running tests doesn't seem work. I saw that there is a [patch to disable index store](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/development/compilers/swift/swiftpm/default.nix#L46) applied to swiftpm and a mention that [checks are disabled](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/development/compilers/swift/swiftpm/default.nix#L452) due to the `libIndexStore.so` requirement. What would be needed to add support for `swift-test`?

### Steps to reproduce

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs =
    { nixpkgs, ... }@inputs:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      eachSystem = fn: nixpkgs.lib.genAttrs systems (system: fn (inputs // { inherit system; }));
    in
    {
      devShells = eachSystem (
        { nixpkgs, system, ... }:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          default = pkgs.mkShell.override { stdenv = pkgs.swift.stdenv; } {
            packages = with pkgs; [
              swift
              swiftpm
              swiftPackages.XCTest
            ];

            LD_LIBRARY_PATH = "${pkgs.swiftPackages.Dispatch}/lib";
          };
        }
      );
    };
}
```
```sh
nix develop . --command bash -c "swift package init && swift test"
```

### Expected behaviour

swift tests running

### Screenshots

_No response_

### Relevant log output

```console
warning: 'swift-example': Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target 
compilers in mind. You may want to use an un-wrapped compiler instead.
Building for debugging...
error: open("/nix/store/0jxc9ngpcybbfcl3vd8vfhfdvjql7pzv-swift-5.8-lib/lib/libIndexStore.so: cannot open shared object file: No such file or directory")
[0/6] Wrapping AST for swift-exampleTests for debugging
error: fatalError
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.4-asahi, NixOS, 25.05 (Warbler), 25.05.20250121.9e4d519`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/irknf7niks2djxz4csh7sr44wwrs082y-source`


### Notify maintainers

@dduan @stephank @trepetti @trundle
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
GitHub: https://github.com/NixOS/nixpkgs/issues/379859
