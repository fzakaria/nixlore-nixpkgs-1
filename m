From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kanidm: Inconsistent declaration of admin socket path
Date: Mon, 19 May 2025 21:58:27 +0000
Message-ID: <408875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408875
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The kanidm package calculates a socket path, but the corresponding systemd service unit configuration doesn't match.

Package sets `/run/kanidm/sock` as path here;

https://github.com/NixOS/nixpkgs/blob/292fa7d4f6519c074f0a50394dbbe69859bb6043/pkgs/by-name/ka/kanidm/generic.nix#L62

NixOS module configures `/run/kanidmd` as runtimedirectory (with binding below) here;

https://github.com/NixOS/nixpkgs/blob/ca49c4304acf0973078db0a9d200fd2bae75676d/nixos/modules/services/security/kanidm.nix#L890-L899

These paths should be the same. This discrepancy causes kanidm to fail out of the box.

### Steps to reproduce

1. Clean install kanidm through the nixos module
    - version 1.5 or 1.6 both have the same issue
    - log level `info` is enough to get error logs
2. Observe error `[..] socket at /run/kanidm/sock: File or path does not exist`

The error refers to the directory `/run/kanidm` not existing.

### Expected behaviour

Kanidm should not error and shutdown trying to create a socket file at `/run/kanidm/sock`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Workaround;

```nix
  systemd.services.kanidm = {
    serviceConfig.RuntimeDirectory = [ "kanidm" ];
  };
```

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.11 (Xantusia), 25.11.20250518.292fa7d`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/wkjmkjrfr9ik1blw8zmv9g5xjl412py8-source`

### Notify maintainers

@Flakebi @oddlama NixOS module maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/408875
