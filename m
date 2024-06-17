From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Mon, 17 Jun 2024 19:44:24 +0000
Message-ID: <294314.c2174292076@nixpkgs.nixlore.dev>
In-Reply-To: <294314@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#issuecomment-2174292076
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> while running `tests.clevisBcachefs`:
> 
> > trace: warning: The user 'root' has multiple of the options
> > `hashedPassword`, `password`, `hashedPasswordFile`, `initialPassword`
> > & `initialHashedPassword` set to a non-null value.
> > The options silently discard others by the order of precedence
> > given above which can lead to surprising results. To resolve this warning,
> > set at most one of the options above to a non-`null` value.
> 
> A installer test failed with Clevis command:
> 
> > vm-test-run-installer-clevis-bcachefs> subtest: Create the Clevis secret with Tang
> > vm-test-run-installer-clevis-bcachefs> installer: waiting for unit network-online.target
> > vm-test-run-installer-clevis-bcachefs> (finished: waiting for unit network-online.target, in 0.02 seconds)
> > vm-test-run-installer-clevis-bcachefs> installer: must succeed: echo -n password | clevis encrypt sss '{"t": 2, "pins": {"tpm2": {}, "tang": {"url": "[http://192.168.1.2"}}}](http://192.168.1.2%22%7D%7D%7D)' -y > /mnt/etc/nixos/clevis-secret.jwe
> > vm-test-run-installer-clevis-bcachefs> installer #
> > vm-test-run-installer-clevis-bcachefs> installer # Command 'clevis encrypt tpm2 {} -y' is invalid
> > vm-test-run-installer-clevis-bcachefs> installer #
> > vm-test-run-installer-clevis-bcachefs> installer # Usage: clevis COMMAND [OPTIONS]
> > vm-test-run-installer-clevis-bcachefs> installer #
> > vm-test-run-installer-clevis-bcachefs> installer #
> > vm-test-run-installer-clevis-bcachefs> installer: output:
> > vm-test-run-installer-clevis-bcachefs> Test "Create the Clevis secret with Tang" failed with error: "command `echo -n password | clevis encrypt sss '{"t": 2, "pins": {"tpm2": {}, "tang": {"url": "http://192.168.1.2"}}}' -y > /mnt/etc/nixos/clevis-secret.jwe` failed (exit code 1)"
> > vm-test-run-installer-clevis-bcachefs> cleanup
> > vm-test-run-installer-clevis-bcachefs> kill machine (pid 8)
> > vm-test-run-installer-clevis-bcachefs> qemu-kvm: terminating on signal 15 from pid 4 (/nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11)
> > vm-test-run-installer-clevis-bcachefs> kill machine (pid 41)
> > vm-test-run-installer-clevis-bcachefs> qemu-kvm: terminating on signal 15 from pid 4 (/nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11)
> > vm-test-run-installer-clevis-bcachefs> (finished: cleanup, in 0.06 seconds)
> > vm-test-run-installer-clevis-bcachefs> kill vlan (pid 5)

I'm not sure I understand these errors or your comment - are you claiming they don't indicate an issue with the new version? Such failures seem pretty serious from reading the name of the `nixosTests` attributes that failed:

```
    inherit (nixosTests.installer) clevisBcachefs clevisBcachefsFallback clevisLuks clevisLuksFallback clevisZfs clevisZfsFallback;
    clevisLuksSystemdStage1 = nixosTests.installer-systemd-stage-1.clevisLuks;
    clevisLuksFallbackSystemdStage1 = nixosTests.installer-systemd-stage-1.clevisLuksFallback;
    clevisZfsSystemdStage1 = nixosTests.installer-systemd-stage-1.clevisZfs;
    clevisZfsFallbackSystemdStage1 = nixosTests.installer-systemd-stage-1.clevisZfsFallback;
```
