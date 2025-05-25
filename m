From: "bravely-beep" <bravely-beep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.transmission: Service fails to launch
Date: Sun, 25 May 2025 10:46:26 +0000
Message-ID: <410761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410761
X-GitHub-Login: bravely-beep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

~~When the `Downloads` and `.incomplete` directories are symbolic links, the Transmission systemd service fails to launch.~~

After further testing, it appears that the Transmission systemd service fails to launch *unconditionally*. (The symbolic links in my setup were irrelevant, and unrelated to the symbolic links mentioned in the error message.)

### Steps to reproduce

1. Add the following to `configuration.nix`:
```
services.transmission = {
    enable = true;
    package = pkgs.transmission_4;
};
```
2. Rebuild the system.

### Expected behaviour

The transmission service boots correctly with no systemd errors.

### Screenshots

_No response_

### Relevant log output

```console
× transmission.service - Transmission BitTorrent Service
     Loaded: loaded (/etc/systemd/system/transmission.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Sun 2025-05-25 11:16:01 BST; 27min ago
 Invocation: acbbfe9900154ae2a2206c464465f210
    Process: 1278 ExecStartPre=/nix/store/99jfhag68pijv2smlf8s0sszzi6327gl-transmission-prestart (code=exited, status=238/STATE_DIRECTORY)
         IP: 0B in, 0B out
         IO: 4K read, 0B written
   Mem peak: 2.1M
        CPU: 10ms

May 25 11:16:01 josh-desktop systemd[1]: Starting Transmission BitTorrent Service...
May 25 11:16:01 josh-desktop (prestart)[1278]: transmission.service: Failed to set up special execution directory in /var/lib: Too many levels of symbolic links
May 25 11:16:01 josh-desktop (prestart)[1278]: transmission.service: Failed at step STATE_DIRECTORY spawning /nix/store/99jfhag68pijv2smlf8s0sszzi6327gl-transmission-prestart: Too many levels of symbolic links
May 25 11:16:01 josh-desktop systemd[1]: transmission.service: Control process exited, code=exited, status=238/STATE_DIRECTORY
May 25 11:16:01 josh-desktop systemd[1]: transmission.service: Failed with result 'exit-code'.
May 25 11:16:01 josh-desktop systemd[1]: Failed to start Transmission BitTorrent Service.
```

### Additional context

This setup worked fine on the previous stable release NixOS 24.11, so something probably changed with the module between versions. This is a regression.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250522.55d1f92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/2g8wdl6qgkpk9dhj9rir7zkf9nxnjqzw-source`


### Notify maintainers

@ju1m 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/410761
