From: "TLMcNulty" <TLMcNulty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop: In-app update workflow breaks system package, removal does not work
Date: Wed, 15 Jan 2025 18:00:19 +0000
Message-ID: <374114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374114
X-GitHub-Login: TLMcNulty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Apple M2 w/ Asahi and nix apple-silicon-support.

Added signal-desktop to enviornment.systemPackages some time ago. At some point signal released a new version, triggering the restart notification in the application, which I clicked without thinking. This ran and then basically rendered the application unusable. I removed the entry from the config.nix module, but the application entry on my task launcher remained, though the icon was gone, and clicking it still opens a disconnected and out of date version of signal. 

I suppose the application updater ran and placed a new version somewhere completely outside of the nixos management. I've looked only with the barest of effort but haven't been able to clean up whatever it did. 

How are you supposed to manage the version of this package if their infrastructure is typically doing the releases? Just wait until something is merged to nixpkgs and then rebuild? 

How do I clean up the mess this has left behind? Would placing this in a userpackage module change anything?

### Steps to reproduce

Add signal-desktop to systemPackages, wait for new version and install. Remove signal-desktop from systemPackages.

### Expected behaviour

Signal-desktop should function. Removing the entry from systemPackages should remove the application

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

➜  nixos nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/l89n0m4n2kn8ciry50f9fkr4vnpwdjnm-stdenv-linux
copying path '/nix/store/l89n0m4n2kn8ciry50f9fkr4vnpwdjnm-stdenv-linux' from 'https://cache.nixos.org/'...
 - system: `"aarch64-linux"`
 - host os: `Linux 6.10.6-asahi, NixOS, 24.11 (Vicuna), 24.11pre675862.ad416d066ca1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"apple-silicon-support, nixos, nixpkgs, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/374114
