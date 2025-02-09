From: "techyporcupine" <techyporcupine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/restic.server: Dependency failed for Restic REST Server.
Date: Sun, 09 Feb 2025 20:40:41 +0000
Message-ID: <380719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380719
X-GitHub-Login: techyporcupine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Hello! 
When using the Restic REST Server module, I have noticed that after a reboot of the host, the server fails to start with the message `Dependency failed for Restic REST Server.`, and requires the service to be manually started.

### Steps to reproduce

1. Enable Restic REST Server with NixOS module.
2. Verify that it is working.
3. Reboot host
4. Verify that the service has failed with the message "Dependency failed for Restic REST Server."

### Expected behaviour

I would expect the service to start and function as normal.

### Screenshots

_No response_

### Relevant log output

```console
Feb 09 15:18:10 helium systemd[1]: Dependency failed for Restic REST Server.
```

### Additional context
```nix
      restic.server = lib.mkIf cfg.server.enable {
        enable = true;
        extraFlags = ["--no-auth"];
        dataDir = "/mnt/1TB_Backup/restic";
        listenAddress = "100.64.0.6:8000";
        prometheus = true;
      };
```
Still has the issue even with prometheus disabled.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 24.11 (Vicuna), 24.11.20250206.f5a32fa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/5bni29qxcvbqygs8asgzd7gf5vvrs6ay-source`

### Notify maintainers

@bachp 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/380719
