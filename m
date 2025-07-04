From: "PedrobyJoao" <PedrobyJoao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nix-gc: No validation for nix.gc.options leads to silent runtime failures
Date: Fri, 04 Jul 2025 22:10:47 +0000
Message-ID: <422538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422538
X-GitHub-Login: PedrobyJoao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The NixOS module for automatic garbage collection (nix-gc) allows users to provide custom command-line flags through the nix.gc.options setting.

The bug is that the module does not validate these flags. If a user provides an invalid or misspelled flag, the system configuration will build and deploy successfully without any warning.

However, when the garbage collection service later runs in the background, the command will fail due to the invalid flag. This failure is silent to the user, who will likely be unaware that garbage is not being collected on their system, which can lead to the disk filling up unexpectedly.

### Steps to reproduce

1. Add the following to your nixos config:
```nix
nix.gc.automatic = true;
nix.gc.options = "--this-is-not-a-real-flag";
```

2. Rebuild nixos: `sudo nixos-rebuild switch`.
  The command will complete successfully, which demonstrates the bug as it accepts an invalid configuration.

3. To trigger the error immediately, manually start the service by running: `sudo systemctl start nix-gc.service`

4. Check the status of the service with this command: `systemctl status nix-gc.service`
  You will see that the service is marked as "failed".

5. To see the exact error message, view the logs for the service by running:
  `journalctl -u nix-gc.service`

  The output will show an error message from nix-collect-garbage, such as
  "error: unrecognized argument '--this-is-not-a-real-flag'".

### Expected behaviour

The expected behavior is for the system build process (nixos-rebuild) to detect the invalid flag and fail immediately.

### Screenshots

_No response_

### Relevant log output

```console
journalctl -u nix-gc.service
...
Jul 04 18:32:41 anathem systemd[1]: Starting Nix Garbage Collector...
Jul 04 18:32:41 anathem nix-gc-start[46807]: error: unrecognised flag '--delet-older-than'
Jul 04 18:32:41 anathem nix-gc-start[46807]: Try '/nix/store/p498cb4g05qzc792i60qsfdc248g02gy-nix-2.28.3/bin/nix-collect-garbage --help' for more informatio>
Jul 04 18:32:41 anathem systemd[1]: nix-gc.service: Main process exited, code=exited, status=1/FAILURE
Jul 04 18:32:41 anathem systemd[1]: nix-gc.service: Failed with result 'exit-code'.
Jul 04 18:32:41 anathem systemd[1]: Failed to start Nix Garbage Collector.

# (As you can see, it silently failed because of a typo on one of the flags that I have set)
```

### Additional context

The same bug might occur with other programs being executed by build as well. (my guess)

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250621.4206c4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/si3k775n94ax09w3cjgc5hr2vjs84v7m-source`
```

### Notify maintainers


@flokli 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/422538
