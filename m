From: "DanielSincere" <DanielSincere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XcodeGen: Missing resource files
Date: Sat, 18 Jan 2025 22:35:19 +0000
Message-ID: <374898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374898
X-GitHub-Login: DanielSincere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Hello, love that xcodegen is supported here in nix. However, it's not installed correctly. I'm getting the following errors when I run it, which results a different xcodeproj file, compared to running xcodegen when installed by [homebrew](https://brew.sh/) or [mint](https://github.com/yonaskolb/Mint). I cannot switch to Nix until this is resolved, as I rely on xcodegen.

Here is my error:
```
Running `xcodegen generate -s ./xcodegen.yml`
⚙️  Generating plists...
⚙️  Generating project...
No "base" settings found
No "debug config" settings found
No "release config" settings found
No "iOS" settings found
⚙️  Writing project...
```

I see that @DimitarNestorov received a similar error [here](https://github.com/NixOS/nixpkgs/pull/367199#issuecomment-2564647131).

The missing files are static settings files packaged along side the xcodegen binary, from the SettingsPresets folder in [source code](https://github.com/yonaskolb/XcodeGen/tree/master/SettingPresets).

### Steps to reproduce

run xcodegen and notice the warnings about settings not found.

### Expected behaviour

There should be no warnings about missing necessary resources

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.7`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`



### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/374898
