From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/system/boot/luksroot.nix: cryptsetup-askpass never exits
Date: Mon, 02 Jun 2025 08:01:41 +0000
Message-ID: <413165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413165
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Since a few months, this script is not correctly exiting or triggering a state that it did before where you could unlock remotely. The unlock still goes through, but it hangs like this:
```
Passphrase for /dev/disk/by-partlabel/disk-one-luks: 
Waiting 10 seconds for LUKS to request a passphrase.........
```
I believe this is because of the change that was made that emits "Exiting shell".

### Steps to reproduce

Have `boot.initrd.network.ssh` enabled with either `shell = "/bin/cryptsetup-askpass"` or a `postCommand` that appends to `cryptsetup-askpass` to `/root.profile`.

Run:

1. ```echo -n "<passphrase>" | ssh <host> ``` - errors out, does not unlock disk, it used to
2. ```echo "<passphrase>" | ssh <host> ``` - does unlock disk, but command never exits

### Expected behaviour

I would expect the disk to be unlocked with the correct passphrase and the remote command to exit after 10 secs

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.11 (Xantusia), 25.11.20250528.96ec055`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/2q205l7a46885nq31vvji40m30bygzzj-source`

### Notify maintainers

Not sure where to find maintainers, pinging last 3 committers @hugolgst, @rnhmjoj, @ck3d.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413165
