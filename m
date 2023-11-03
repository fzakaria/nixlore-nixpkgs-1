From: "sburris0" <sburris0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JACK applications can no longer connect to pipewire with JACK support
Date: Fri, 03 Nov 2023 02:02:17 +0000
Message-ID: <265128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265128
X-GitHub-Login: sburris0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Sometime in the last ~2 months, JACK applications became unable to connect to pipewire.
I have previously been using the reaper DAW with its JACK output + pipewire's JACK support, but this no longer works.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `services.pipewire.jack.enable = true;`
2. Install a JACK application (I tested reaper, qjackctl, and spectrojack)
3. Start the application
4. Observe the following errors in stdout:
```
Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
jack server is not running or cannot be started
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
error creating client
```
#### Repro notes
* Has occurred on both of my machines
* Someone else was unable to reproduce in a fresh VM

### Expected behavior
I expect JACK applications to be able to connect to pipewire as they did previously.

### Notify maintainers
@K900 @Kranzes

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.11, NixOS, 23.11 (Tapir), 23.11pre537656.7c9cc5a6e5d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(spencer): `""`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265128
