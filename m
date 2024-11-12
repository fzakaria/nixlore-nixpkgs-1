From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Tue, 12 Nov 2024 18:39:48 +0000
Message-ID: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
apple_sdk now has a setup hook that sets the environment variable `DEVELOPER_DIR`. This is propagated to devshells through stdenv. When /usr/bin/git from Apple's Xcode Command Line Tools is run in a Nix devshell, it references `DEVELOPER_DIR`, changes its behavior, and fails. Other tools from Xcode Command Line Tools may also be affected.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download flake in https://github.com/midchildan/playground/blob/main/2024-11-darwin-devshell/flake.nix
2. Run commands in https://github.com/midchildan/playground/blob/main/2024-11-darwin-devshell/README.md

### Expected behavior
Apple's /usr/bin/git runs normally in a devshell.

### Screenshots
```
❯ git rev-parse HEAD
warning: unhandled Target key DefaultVariant
warning: unhandled Target key SupportedTargets
warning: unhandled Target key VersionMap
warning: unhandled Target key Variants
warning: unhandled Target key DebuggerOptions
warning: unhandled Product key iOSSupportVersion
warning: unhandled Target key DefaultVariant
warning: unhandled Target key SupportedTargets
warning: unhandled Target key VersionMap
warning: unhandled Target key Variants
warning: unhandled Target key DebuggerOptions
warning: unhandled Product key iOSSupportVersion
warning: unhandled Target key DefaultVariant
warning: unhandled Target key SupportedTargets
warning: unhandled Target key VersionMap
warning: unhandled Target key Variants
warning: unhandled Target key DebuggerOptions
warning: unhandled Product key iOSSupportVersion
error: tool 'git' not found
```

### Additional context
I'm not sure if there's a good fix for this. In a typical devshell, `DEVELOPER_DIR` and maybe also `SDKROOT` are probably unnecessary. But in some cases like running `nix develop` against a package, there might be a need. I don't think there's a way to distinguish the two without knowing the user intent.

Furthermore, I used Devenv in my example and easy workarounds like setting `env.DEVELOPER_DIR = ""` or `enterShell = "unset DEVELOPER_DIR"` didn't work because they ran either too early or too late. Both of these cases are in the reproduction code. The workaround that worked was adding a setup hook that unsets the environment variables to stdenv. So maybe something similar can be added to Nixpkgs as `stdenvNoAppleSdkVars`, but there's still a discoverability problem.

```nix
stdenv = pkgs.stdenvAdapters.overrideInStdenv pkgs.stdenvNoCC [
  (pkgs.makeSetupHook { name = "unset-apple-sdk-vars"; } (
    pkgs.writeShellScript "unset-apple-sdk-vars.sh" ''
      unset DEVELOPER_DIR SDKROOT
    ''
  ))
];
```

### Notify maintainers

@reckenrode 

### Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.0.0, macOS 15.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `""`
 - nixpkgs: `/Users/midchildan/.nix-defexpr/50-home-manager/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355486
