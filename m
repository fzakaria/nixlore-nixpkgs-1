From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cryptpad: missing coreutils
Date: Mon, 19 May 2025 15:17:03 +0000
Message-ID: <408753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408753
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Cryptpad is currently broken in unstable/master. This is the log when service is attempted to start:
```text
May 19 18:13:05 desktop systemd[1]: Started Cryptpad service.
May 19 18:13:06 desktop cryptpad[75577]: /nix/store/ippd6xydgxjj0fl0b9qzadd9mg619a7m-cryptpad-2024.12.0/bin/cryptpad: line 2: ln: command not found
May 19 18:13:06 desktop systemd[1]: cryptpad.service: Main process exited, code=exited, status=127/n/a
May 19 18:13:06 desktop systemd[1]: cryptpad.service: Failed with result 'exit-code'.
May 19 18:13:06 desktop systemd[1]: cryptpad.service: Scheduled restart job, restart counter is at 5.
May 19 18:13:06 desktop systemd[1]: cryptpad.service: Start request repeated too quickly.
May 19 18:13:06 desktop systemd[1]: cryptpad.service: Failed with result 'exit-code'.
May 19 18:13:06 desktop systemd[1]: Failed to start Cryptpad service.
```

To me it seems like coreutils are missing somewhere.
The version in stable 24.11 works fine.

PS. I tried to update from stable because on stable sheet downloads are broken..

### Steps to reproduce

```nix
{ inputs, pkgs-unstable, ... }: {
  disabledModules = [ "services/web-apps/cryptpad.nix" ];
  imports = [ "${inputs.nixpkgs-master}/nixos/modules/services/web-apps/cryptpad.nix" ];

  services.cryptpad = {
    enable = true;
    package = pkgs-unstable.cryptpad;
  };
}
```

### Expected behaviour

Service starting.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.25, NixOS, 24.11 (Vicuna), 24.11.20250427.26245db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/acmpqcz4y7dzn34qnn4h097zm97q7sm8-source`

### Notify maintainers

@martinetd 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/408753
