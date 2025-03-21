From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-darwin NixOS Test Driver VM with graphical interface hangs on network access
Date: Fri, 21 Mar 2025 11:52:55 +0000
Message-ID: <391833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391833
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When clicking through a test VM image I noticed that if I do anything that does network access, the VM hangs. I see the following in the test driver logs:

```
xfce # [   99.049321] virtio_net virtio0 eth0: NETDEV WATCHDOG: CPU: 0: transmit queue 0 timed out 15712 ms
xfce # [   99.075123] virtio_net virtio0 eth0: TX timeout on queue: 0, sq: output.0, vq: 0x1, name: output.0, 15712000 usecs ago
xfce # [  103.913248] virtio_net virtio0 eth0: NETDEV WATCHDOG: CPU: 0: transmit queue 0 timed out 20572 ms
xfce # [  103.931491] virtio_net virtio0 eth0: TX timeout on queue: 0, sq: output.0, vq: 0x1, name: output.0, 20572000 usecs ago
xfce # [  109.028948] virtio_net virtio0 eth0: NETDEV WATCHDOG: CPU: 0: transmit queue 0 timed out 25692 ms
xfce # [  109.056385] virtio_net virtio0 eth0: TX timeout on queue: 0, sq: output.0, vq: 0x1, name: output.0, 25692000 usecs ago
xfce # [  113.896573] virtio_net virtio0 eth0: NETDEV WATCHDOG: CPU: 0: transmit queue 0 timed out 30556 ms
xfce # [  113.924624] virtio_net virtio0 eth0: TX timeout on queue: 0, sq: output.0, vq: 0x1, name: output.0, 30556000 usecs ago
```

This only happens in a VM image that has a graphical interface. Terminal-only images work fine. Also works fine on Linux, only happens on Macs.

### Steps to reproduce

```console
$ cd nixpkgs
$ nix-build -A nixosTests.paretosecurity.driverInteractive
$ ./result/bin/nixos-test-driver
>>> start_all()
```

Wait for the Xfce4 VM to start up. Open up a Terminal window in the VM, and type `ping 1.1.1.1` or similar. Wait a few seconds and the UI will hang, you can't click anything any more, close windows, etc.

### Expected behaviour

The VM does not hang.

### Screenshots

_No response_

### Relevant log output

_No response_

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixpkgs"`
 - nixpkgs: latest master

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is a bug and not a support request.
- [X] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [X] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/391833
