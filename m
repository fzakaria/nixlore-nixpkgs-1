From: "JeffersonBledsoe" <JeffersonBledsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwarden-desktop: SSH Agent not configurable on macOS
Date: Thu, 03 Jul 2025 10:57:06 +0000
Message-ID: <422049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422049
X-GitHub-Login: JeffersonBledsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The BitWarden desktop app has support for using SSH keys. The [docs for configuring this](https://bitwarden.com/help/ssh-agent/#tab-macos-6VN1DmoAVFvm7ZWD95curS) imply that the `.bitwarden-ssh-agent.sock` file should exist in `~/Library/Containers/com.bitwarden.desktop/Data` when installed from the App Store or `~/.bitwarden-ssh-agent.sock` if installed from a DMG. However this file doesn't exist in either of those locations

### Steps to reproduce

1. Install bitwarden-desktop and login
2. Create an SSH key
3. Enable "Enable SSH Agent"
4. Follow the [steps to enable the agent](https://bitwarden.com/help/ssh-agent/#tab-macos-6VN1DmoAVFvm7ZWD95curS)
5. See that the file doesn't exist

### Expected behaviour

Enable it should allow me to use the agent

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.7.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/9239biv46qmqym6njxxzx9d8c957208x-source`
 - ```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@amarshall

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422049
