From: "mfenniak" <mfenniak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: calibre-web
Date: Sat, 05 Jul 2025 16:29:50 +0000
Message-ID: <422737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422737
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

Updated server nixpkgs:
```
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/a676066377a2fe7457369dd37c31fd2263b662f4?narHash=sha256-zW/OFnotiz/ndPFdebpo3X0CrbVNf22n4DjN2vxlb58%3D' (2025-06-26)
  → 'github:NixOS/nixpkgs/7a732ed41ca0dd64b4b71b563ab9805a80a7d693?narHash=sha256-u7ubvtxdTnFPpV27AHpgoKn7qHuE7sgWgza/1oj5nzA%3D' (2025-07-03)
```
Which has a config with a default calibre-web package:
```
 services.calibre-web = {
    enable = true;
    options = {
      enableBookConversion = true;
      enableBookUploading = true;
      enableKepubify = true;
    };
  };
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/301121138

### Relevant log output
```console
calibre-web> adding 'calibreweb-0.6.24.dist-info/entry_points.txt'
calibre-web> adding 'calibreweb-0.6.24.dist-info/top_level.txt'
calibre-web> adding 'calibreweb-0.6.24.dist-info/RECORD'
calibre-web> removing build/bdist.linux-x86_64/wheel
calibre-web> Successfully built calibreweb-0.6.24-py3-none-any.whl
calibre-web> Finished creating a wheel...
calibre-web> /build/source/dist /build/source
calibre-web> Unpacking to: unpacked/calibreweb-0.6.24...OK
calibre-web> Repacking wheel as ./calibreweb-0.6.24-py3-none-any.whl...OK
calibre-web> /build/source
calibre-web> Finished executing pypaBuildPhase
calibre-web> Running phase: pythonRuntimeDepsCheckHook
calibre-web> Executing pythonRuntimeDepsCheck
calibre-web> Checking runtime dependencies for calibreweb-0.6.24-py3-none-any.whl
calibre-web>   - tornado<6.5,>=6.3 not satisfied by version 6.5.1
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.20250626.a676066`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - channels(mfenniak): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/store/i56fkj8igf4wdvm6dglcj3lzi2j1r7pq-source`

### Notify maintainers

@pborzenkov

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
GitHub: https://github.com/NixOS/nixpkgs/issues/422737
