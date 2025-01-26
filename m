From: "tcmal" <tcmal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/matter-server: No easy way to deal with outdated PAA certificates
Date: Sun, 26 Jan 2025 21:52:29 +0000
Message-ID: <377136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377136
X-GitHub-Login: tcmal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Nixpkg's version of `python-matter-server` has some patches to disable dynamic fetching of PAA certificates, presumably for security & reproducibility.

Unfortunately, if you have a device using a certificate not in that version of PAA, there's no easy way to change this outside of copy-pasting the whole package file, and updating the revision/hash.

### Steps to reproduce

1. Attempt to pair a device that uses a too-new certificate (in my case, an IKEA DIRIGERA hub with up to date firmware)
2. The matter server will fail to pair with an error during the attestation phase.

### Expected behaviour

Device pairs correctly

### Screenshots

_No response_

### Relevant log output

```console
Sending Attestation Request to the device.
(S) Msg TX to 0:FFFFFFFB00000000 [0000] [UDP:[fe80::deadbeef%wlan0]:5540] --- Type 0001:08 (IM:InvokeCommandRequest)
(S) Msg TX to 0:FFFFFFFB00000000 [0000] [UDP:[fe80::deadbeef%wlan0]:5540] --- Type 0000:10 (SecureChannel:StandaloneAck)
(S) Msg RX from 0:FFFFFFFB00000000 [0000] --- Type 0000:10 (SecureChannel:StandaloneAck)
Commissionable Matter node disappeared: AsyncServiceInfo(type='_matterc._udp.local.', name='REDACTED._matterc._udp.local.', addresses=[], port=None, >
(S) Msg RX from 0:FFFFFFFB00000000 [0000] --- Type 0001:09 (IM:InvokeCommandResponse)
Received Command Response Data, Endpoint=0 Cluster=0x0000_003E Command=0x0000_0001
Received Attestation Information from the device
Successfully finished commissioning step 'SendAttestationRequest'
Commissioning stage next step: 'SendAttestationRequest' -> 'AttestationVerification'
Performing next commissioning step 'AttestationVerification'
Verifying attestation
Failed in verifying 'Attestation Information' command received from the device: err 101. Look at AttestationVerificationResult enum to understand the errors
Error on commissioning step 'AttestationVerification': 'src/controller/CHIPDeviceController.cpp:1144: CHIP Error 0x000000AC: Internal error'
Going from commissioning step 'AttestationVerification' with lastErr = 'src/controller/CHIPDeviceController.cpp:1144: CHIP Error 0x000000AC: Internal error' -> 'Cleanup'
Performing next commissioning step 'Cleanup' with completion status = 'src/controller/CHIPDeviceController.cpp:1144: CHIP Error 0x000000AC: Internal error'
Disarming failsafe on device 0xdeadbeef
```

### Additional context

I've worked around this locally by just allowing auto-updating PAA certs:

```nix
  services.matter-server = {
    enable = true;
    package = pkgs.python-matter-server.overridePythonAttrs (old: {
      patches = [ ];
      doCheck = false;
    });

    extraArgs = [
      "--primary-interface=wlan0"
      "--paa-root-cert-dir=/data/storage"
    ];
  };

  # Sometimes also required to make matter-server actually work, according to home-assistant docs
  boot.kernel.sysctl = {
    "net.ipv6.conf.wlan0.accept_ra_rt_info_max_plen" = 64;
    "net.ipv6.conf.wlan0.accept_ra" = 1;
  };
```

It would be nice if this was an option on the module. Failing that, paaCerts can probably be an argument of the derivation so that it can be overridden with `.override`.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.67, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/aria/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/aria/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/aria/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/aria/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/5fpjpa356qcpljidymbalqxq47yjp9lm-lix-2.91.1/share`
 - nixpkgs: `/nix/store/4hpdrd3qvj7nks3rrimqm2jdmcga8isc-source`
```

### Notify maintainers

@leonm1 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/377136
