From: "ac-commits" <ac-commits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vmware-workstation
Date: Tue, 20 May 2025 13:59:26 +0000
Message-ID: <409078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409078
X-GitHub-Login: ac-commits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

# Bug Report: vmware-workstation fails to download on NixOS 24.11

## System Info
- Fresh install of NixOS 24.11

## Steps to Reproduce
1. Add the following to `configuration.nix`:

```bash
  environment.systemPackages = [
    pkgs.vmware-workstation
  ];
```

2. Run:

```bash
  sudo nixos-rebuild switch
```

## Expected Behavior
The build should succeed and `vmware-workstation` should be installed.

## Actual Behavior
The following error is thrown:

```bash
error: cannot download source from any mirror
```

## Additional Notes
- This looks like an issue with the upstream download URL used in the derivation.
- Possibly the VMware download link is no longer valid or requires a different access method.

## Request
Please verify the current source URL and update the package if needed.

 Thank you!
Much appreciated for maintaining this package.



### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: cannot download source from any mirror
```

### Additional context

_No response_

### System metadata

system: `"x86_64-linux"`
host os: `Linux 6.6.90, NixOS, 24.11 (Vicuna), 24.11.717921.5d736263df90`
multi-user?: `yes`
sandbox: `yes`
version: `nix-env (Nix) 2.24.14`
nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@cawilliamson , @vifino 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409078
