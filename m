From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus: 6.6.0 -> 6.7.0
Date: Fri, 15 Nov 2024 18:27:36 +0000
Message-ID: <356230.c2479676940@nixpkgs.nixlore.dev>
In-Reply-To: <356230@nixpkgs.nixlore.dev>
References: <356230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356230#issuecomment-2479676940
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the test fails. I don't remember if it did on the last release:

```
(finished: subtest: virtual tpm can be configured, in 0.03 seconds)
subtest: virtual-machine can be launched and become available
machine: must succeed: incus start instance1
machine # [   51.972376] incusbr0: port 1(tap477b6e20) entered blocking state
machine # [   51.972723] incusbr0: port 1(tap477b6e20) entered disabled state
machine # [   51.973395] tap477b6e20: entered allmulticast mode
machine # [   51.973726] tap477b6e20: entered promiscuous mode
machine # [   51.908946] (udev-worker)[1064]: Network interface NamePolicy= disabled on kernel command line.
machine # [   51.918946] systemd[1]: var-lib-incus-devices-instance1-config.mount.mount: Deactivated successfully.
machine # [   51.995800] tap477b6e20: left allmulticast mode
machine # [   51.996037] tap477b6e20: left promiscuous mode
machine # [   51.996263] incusbr0: port 1(tap477b6e20) entered disabled state
machine # Error: no such file or directory
machine # Try `incus info --show-log instance1` for more info
machine: output:
Test "virtual-machine can be launched and become available" failed with error: "command `incus start instance1` failed (exit code 1)"
cleanup
kill machine (pid 11)
qemu-kvm: terminating on signal 15 from pid 8 (/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/bin/python3.12)
kill vlan (pid 9)
(finished: cleanup, in 0.00 seconds)
2024/11/15 18:15:50 socat[97] E connect(, AF=1 "/build/vm-state-machine/machine-swtpm/socket", 46): No such file or directory
error: builder for '/nix/store/p0zjxpkwgic79p288fcsxbqgzwd1hxlc-vm-test-run-incus-virtual-machine.drv' failed with exit code 1;
       last 25 log lines:
       > subtest: virtual tpm can be configured
       > machine: must succeed: incus config device add instance1 vtpm tpm path=/dev/tpm0
       > (finished: must succeed: incus config device add instance1 vtpm tpm path=/dev/tpm0, in 0.03 seconds)
       > (finished: subtest: virtual tpm can be configured, in 0.03 seconds)
       > subtest: virtual-machine can be launched and become available
       > machine: must succeed: incus start instance1
       > machine # [   51.972376] incusbr0: port 1(tap477b6e20) entered blocking state
       > machine # [   51.972723] incusbr0: port 1(tap477b6e20) entered disabled state
       > machine # [   51.973395] tap477b6e20: entered allmulticast mode
       > machine # [   51.973726] tap477b6e20: entered promiscuous mode
       > machine # [   51.908946] (udev-worker)[1064]: Network interface NamePolicy= disabled on kernel command line.
       > machine # [   51.918946] systemd[1]: var-lib-incus-devices-instance1-config.mount.mount: Deactivated successfully.
       > machine # [   51.995800] tap477b6e20: left allmulticast mode
       > machine # [   51.996037] tap477b6e20: left promiscuous mode
       > machine # [   51.996263] incusbr0: port 1(tap477b6e20) entered disabled state
       > machine # Error: no such file or directory
       > machine # Try `incus info --show-log instance1` for more info
       > machine: output:
       > Test "virtual-machine can be launched and become available" failed with error: "command `incus start instance1` failed (exit code 1)"
       > cleanup
       > kill machine (pid 11)
       > qemu-kvm: terminating on signal 15 from pid 8 (/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/bin/python3.12)
       > kill vlan (pid 9)
       > (finished: cleanup, in 0.00 seconds)
       > 2024/11/15 18:15:50 socat[97] E connect(, AF=1 "/build/vm-state-machine/machine-swtpm/socket", 46): No such file or directory
       For full logs, run 'nix log /nix/store/p0zjxpkwgic79p288fcsxbqgzwd1hxlc-vm-test-run-incus-virtual-machine.drv'.
```
