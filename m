From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gitea-actions-runner: registers hundreds of runners because of permission denied
Date: Sun, 06 Jul 2025 16:12:19 +0000
Message-ID: <422967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422967
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Gitea Page /admin/actions/runners shows lots of registered runners. 

### Steps to reproduce

Add to config: 

```
  services.gitea-actions-runner = {
    instances.default = {
      enable = true;
      name = "buildhost";
      url = "https://git.domain";
      tokenFile = config.age.secrets.gitea-runner-token.path;
      labels = [
        "ubuntu-latest:docker://docker.gitea.com/runner-images:ubuntu-latest"
      ];
    };
  };

  virtualisation.docker.enable = true;
```

### Expected behaviour

registers one runner not hundreds.

### Screenshots

_No response_

### Relevant log output

```console
Jul 06 18:05:46 buildhost systemd[1]: Starting Gitea Actions Runner...
Jul 06 18:05:46 buildhost cb5xb0rgv51n2va5mxjlf3bq74q0vfk0-gitea-register-runner-default[666157]: rm: cannot remove '/var/lib/gitea-runner/default/.runner': No such file or directory
Jul 06 18:05:46 buildhost cb5xb0rgv51n2va5mxjlf3bq74q0vfk0-gitea-register-runner-default[666158]: level=info msg="Registering runner, arch=amd64, os=linux, version=v0.2.11."
Jul 06 18:05:46 buildhost cb5xb0rgv51n2va5mxjlf3bq74q0vfk0-gitea-register-runner-default[666158]: level=warning msg="Runner in user-mode."
Jul 06 18:05:46 buildhost cb5xb0rgv51n2va5mxjlf3bq74q0vfk0-gitea-register-runner-default[666158]: level=debug msg="Successfully pinged the Gitea instance server"
Jul 06 18:05:47 buildhost cb5xb0rgv51n2va5mxjlf3bq74q0vfk0-gitea-register-runner-default[666158]: Error: Failed to register runner: failed to save runner config: open .runner: permission denied
Jul 06 18:05:47 buildhost cb5xb0rgv51n2va5mxjlf3bq74q0vfk0-gitea-register-runner-default[666148]: /nix/store/cb5xb0rgv51n2va5mxjlf3bq74q0vfk0-gitea-register-runner-default: line 24: /var/lib/gitea-runner/default/.labels: Permission denied
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.31, NixOS, 25.05 (Warbler), 25.05.20250630.50ab793`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/yhvvk386srxffsd7369j28lkfaav1bwp-source`

### Notify maintainers

@mweinelt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422967
