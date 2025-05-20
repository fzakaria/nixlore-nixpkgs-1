From: "erahhal" <erahhal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: brscan, udev rules in general
Date: Tue, 20 May 2025 18:50:49 +0000
Message-ID: <409151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409151
X-GitHub-Login: erahhal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

In the last few days I'm unable to build NixOS using nixos-unstable. Many udev rules are breaking, both custom, and ones introduced by packages. For instance, the following config results in a failure:

```
  hardware.sane = {
    enable = true;
    brscan5 = {
      enable = true;
      netDevices = {
        brother = {
          model = "MFC-L2710DW";
          nodename = "BRW8CC84B1E2FC1";
        };
      };
    };
  };
```

failure:

```
┃        > Verifying udev rules using udevadm verify...
┃        > /nix/store/9j69iixcmzbar5zi2bzsgmhb343f00dd-udev-rules/49-brother-mfp-brscan5-1.0.2-2.rules:17 Invalid key 'SYSFS'.
┃        > /nix/store/9j69iixcmzbar5zi2bzsgmhb343f00dd-udev-rules/49-brother-mfp-brscan5-1.0.2-2.rules: udev rules check failed.
```

This ticket seems to cover the same issue, but I believe was resolved prematurely.
#405651

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
┃        > Verifying udev rules using udevadm verify...
┃        > /nix/store/9j69iixcmzbar5zi2bzsgmhb343f00dd-udev-rules/49-brother-mfp-brscan5-1.0.2-2.rules:17 Invalid key 'SYSFS'.
┃        > /nix/store/9j69iixcmzbar5zi2bzsgmhb343f00dd-udev-rules/49-brother-mfp-brscan5-1.0.2-2.rules: udev rules check failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.5, NixOS, 25.05 (Warbler), 25.05.20250508.dda3dcd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/1yvl4w6xbqz33m5xffwy8811lad2gqw4-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/409151
