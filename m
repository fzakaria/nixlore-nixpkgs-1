From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS Integration tests: Re-enable for macOS
Date: Mon, 09 Dec 2024 15:52:57 +0000
Message-ID: <303597.c2528478325@nixpkgs.nixlore.dev>
In-Reply-To: <303597@nixpkgs.nixlore.dev>
References: <303597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303597#issuecomment-2528478325
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We did migrate the mac builders to use the daemon a while ago and by accident we enabled macos virt again. Now it looks like this:

```
Machine state will be reset. To keep it, pass --keep-vm-state
start all VLans
start vlan
running vlan (pid 69970; ctl /private/tmp/nix-build-vm-test-run-testers-lychee-link-check-run.drv-0/vde1.ctl)
(finished: start all VLans, in 0.32 seconds)
Test will time out and terminate in 3600 seconds
run the VM test script
additionally exposed symbols:
    client, example,
    vlan1,
    start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, Machine
start all VMs
client: starting vm
mke2fs 1.47.1 (20-May-2024)
qemu-system-x86_64: Error: ret = [unknown hv_return value] (0x4, at ../accel/hvf/hvf-accel-ops.c:328)
```
https://hydra.nixos.org/build/281483655
