From: "leon-thomm" <leon-thomm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: runNixOSTest fails with sharedDirectories
Date: Mon, 24 Jun 2024 18:10:21 +0000
Message-ID: <322228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322228
X-GitHub-Login: leon-thomm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`nixpkgs.testers.runNixOSTest` fails when a machine is launched whose `virtualization` config value includes `sharedDirectories`.

### Steps To Reproduce

Consider the following NixOS test:
```Nix
let
  nixpkgs = <nixpkgs>;
  pkgs = import nixpkgs { config = {}; overlays = []; };
in
pkgs.testers.runNixOSTest {
  name = "my-test";
  nodes.machine = { config, pkgs, ... }: {
    # QEMU
    config.virtualisation = {
      sharedDirectories = {
        projects = {source="/home/leon/projects/"; target="/mnt/shared/projects";};
      };
    };
    # root user
    config.users.users.root = {};
    config.system.stateVersion = "23.11";
  };
  testScript = ''
    start_all()
    machine.succeed("ls /mnt/shared/projects")
  '';
}
```
Ensure that the shared directory (here `/home/leon/projects`) actually exists. Running `nix-build` will yield an error
```
$ nix-build nixostest-issue.nix
this derivation will be built:
  /nix/store/hj0m2cppcjz1gi2gf3vndp0zqbgkrkzg-vm-test-run-my-test.drv
building '/nix/store/hj0m2cppcjz1gi2gf3vndp0zqbgkrkzg-vm-test-run-my-test.drv'...
Machine state will be reset. To keep it, pass --keep-vm-state
start all VLans
start vlan
running vlan (pid 7; ctl /build/vde1.ctl)
(finished: start all VLans, in 0.00 seconds)
Test will time out and terminate in 3600 seconds
run the VM test script
additionally exposed symbols:
    machine,
    vlan1,
    start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, Machine
start all VMs
machine: starting vm
cleanup
(finished: cleanup, in 0.00 seconds)
Traceback (most recent call last):
  File "/nix/store/8krr18isb8klygvzxjk0l0ybmiz2kmjf-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/8krr18isb8klygvzxjk0l0ybmiz2kmjf-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/__init__.py", line 126, in main
    driver.run_tests()
  File "/nix/store/8krr18isb8klygvzxjk0l0ybmiz2kmjf-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 159, in run_tests
    self.test_script()
  File "/nix/store/8krr18isb8klygvzxjk0l0ybmiz2kmjf-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 151, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 1, in <module>
  File "/nix/store/8krr18isb8klygvzxjk0l0ybmiz2kmjf-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 169, in start_all
    machine.start()
  File "/nix/store/8krr18isb8klygvzxjk0l0ybmiz2kmjf-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/machine.py", line 1132, in start
    self.qmp_client = QMPSession.from_path(self.qmp_path)
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8krr18isb8klygvzxjk0l0ybmiz2kmjf-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/qmp.py", line 50, in from_path
    return cls(sock)
           ^^^^^^^^^
  File "/nix/store/8krr18isb8klygvzxjk0l0ybmiz2kmjf-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/qmp.py", line 44, in __init__
    self.send("qmp_capabilities")
  File "/nix/store/8krr18isb8klygvzxjk0l0ybmiz2kmjf-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/qmp.py", line 98, in send
    return self._wait_for_new_result()
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8krr18isb8klygvzxjk0l0ybmiz2kmjf-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/qmp.py", line 58, in _wait_for_new_result
    self.read_pending_messages()
  File "/nix/store/8krr18isb8klygvzxjk0l0ybmiz2kmjf-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/qmp.py", line 62, in read_pending_messages
    line = self.reader.readline()
           ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8dzgagiwp6xi6hahsdgq6y4kb5v8kn4j-python3-3.11.8/lib/python3.11/socket.py", line 706, in readinto
    return self._sock.recv_into(b)
           ^^^^^^^^^^^^^^^^^^^^^^^
ConnectionResetError: [Errno 104] Connection reset by peer
kill vlan (pid 7)
error: builder for '/nix/store/hj0m2cppcjz1gi2gf3vndp0zqbgkrkzg-vm-test-run-my-test.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/nix/store/8krr18isb8klygvzxjk0l0ybmiz2kmjf-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/qmp.py", line 58, in _wait_for_new_result
       >     self.read_pending_messages()
       >   File "/nix/store/8krr18isb8klygvzxjk0l0ybmiz2kmjf-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/qmp.py", line 62, in read_pending_messages
       >     line = self.reader.readline()
       >            ^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/8dzgagiwp6xi6hahsdgq6y4kb5v8kn4j-python3-3.11.8/lib/python3.11/socket.py", line 706, in readinto
       >     return self._sock.recv_into(b)
       >            ^^^^^^^^^^^^^^^^^^^^^^^
       > ConnectionResetError: [Errno 104] Connection reset by peer
       > kill vlan (pid 7)
       For full logs, run 'nix-store -l /nix/store/hj0m2cppcjz1gi2gf3vndp0zqbgkrkzg-vm-test-run-my-test.drv'.
```
Once I remove the share, the build passes. The directory exists, so I guess this has to do with the build sandboxing?

### Expected behavior

A passing build.

### Additional context

I might be misusing some parts here, since there is little documentation on them I mostly followed what seemed sensible given the Nixpkgs code. If this is not the correct way to share a directory with the host, please let me know how I should do it.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.88, NixOS, 23.11 (Tapir), 23.11.6759.0638fe2715d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322228
