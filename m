From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gns3-server: ubridge doesn't work
Date: Thu, 29 Feb 2024 06:41:57 +0000
Message-ID: <292258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292258
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to start docker appliences I get the following error:
```
uBridge requires root access or the capability to interact with network adapters
```

I viewed module source, and noticied that `ubridge_path` is set to `/nix/store/...` package, rather than `/run/wrappers/bin/ubridge` which gives those capabilities.

I have created PR (#292095) to fix this. But then run into another problem, it finds the wrapper, but fails when it tries to verify version with an error.
```
Could not determine uBridge version for /run/wrappers/bin/ubridge
```

After few patches to `gns3-server` code, I got a more informative error:
```
Could not determine uBridge version, error: failed to inherit capabilities: Operation not permitted
```

I have searched for this error, and it originates from [nixos/modules/security/wrappers/wrapper.c](https://github.com/NixOS/nixpkgs/blob/9f21aa90cb8c078969543956d88c19696b646743/nixos/modules/security/wrappers/wrapper.c#L110)

Unfortunatly at this point of diagnostic my knowledge is lacking with respect to capabilites, and C.

Also `gns3-server` package works fine when started as a user with `ubridge` group (with the wrapper in `ubridge_path`). It looks like it has something to do with systemd, systemd service configuration or hardening. I tried commenting out the later, but it didn't change much.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `services.gns3-server` and `services.gns3-server.ubridge`
2. Create any Docker applience
3. Try to start Docker applience

### Expected behavior
Docker applience start without errors

### Notify maintainers

@anthonyroussel

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 24.05 (Uakari), 24.05.20240226.13aff9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(dsuetin): `""`
 - nixpkgs: `/nix/store/1gpgihsi21bni03hy6i5ccw9lfrhnbqi-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292258
