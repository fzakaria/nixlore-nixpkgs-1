From: "ninjack-dev" <ninjack-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kanata: Improper permissions to access config file in user directory
Date: Tue, 06 May 2025 16:59:09 +0000
Message-ID: <404687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404687
X-GitHub-Login: ninjack-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Currently, setting the `configFile` attribute for a keyboard to a path in the user's home directory causes the service to fail, as it cannot access the configuration file.

Here is a cursory analysis of the likely reasons:
- `ProtectHome` - this is set to `true` in the [module definition](https://github.com/NixOS/nixpkgs/blob/5b35d248e9206c1f3baf8de6a7683fee126364aa/nixos/modules/services/hardware/kanata.nix#L156)--setting it to `"read-only"` was a necessary step to fix it.
- `DynamicUser` is also set to true, which disallows access to an arbitrary user's home directory.
- `User` was an additional unit config I set in lieu of `DynamicUser`.

### Steps to reproduce

In NixOS configuration, enable the module, and for a given keyboard, supply a path to a config file in a user's home directory:
```nix
  services.kanata = {
    enable = true;
    keyboards.<keyboard> = {
      configFile = "/home/<user>/.config/kanata/config.kbd";
      devices = [
        ...
      ];
    };
  };
```
Rebuilding the system will cause the `kanata-<keyboard>` service to fail on startup, as it cannot access the config file.

### Expected behaviour

The service would access the config file and start normally.

### Screenshots

_No response_

### Relevant log output
```console
May 06 09:21:35 nixos-laptop systemd[1]: Starting kanata-<keyboard>.service...
May 06 09:21:35 nixos-laptop kanata[2267272]: 09:21:35.3229 [INFO] kanata v1.8.1 starting
May 06 09:21:35 nixos-laptop kanata[2267272]: 09:21:35.3230 [ERROR] Could not find the config file (/home/<user>/.config/kanata/config.kbd)
May 06 09:21:35 nixos-laptop kanata[2267272]: For more info, pass the `-h` or `--help` flags.
May 06 09:21:35 nixos-laptop kanata[2267272]: Press enter to exit
May 06 09:21:35 nixos-laptop kanata[2267272]: Error: Could not find the config file (/home/<user>/.config/kanata/config.kbd)
May 06 09:21:35 nixos-laptop kanata[2267272]: For more info, pass the `-h` or `--help` flags.
May 06 09:21:35 nixos-laptop systemd[1]: kanata-<keyboard>.service: Main process exited, code=exited, status=1/FAILURE
May 06 09:21:35 nixos-laptop systemd[1]: kanata-<keyboard>.service: Failed with result 'exit-code'.
May 06 09:21:35 nixos-laptop systemd[1]: Failed to start kanata-<keyboard>.service.
```
### Additional context

As a temporary workaround, I modified these values in the service configuration:
```nix
systemd.services.kanata-<keyboard>.serviceConfig = {
    ProtectHome = lib.mkForce "read-only";
    DynamicUser = lib.mkForce false;
    User = lib.mkForce "<username>";
  };
```
These allow the service to start as expected.

A fix will potentially need to involve enabling/disabling `ProtectHome`/`DynamicUser` depending on whether or not a config file is passed to preserve the current behavior.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.3-zen1, NixOS, 24.11 (Vicuna), 24.11.20250505.5b35d24`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/wxb0mwz1mgrg49d47rwnbdfldsgl2k83-source`

### Notify maintainers

@jian-lin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404687
