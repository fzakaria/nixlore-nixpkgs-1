From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.7.0-unstable-2024-05-09 -> 1.9.2
Date: Wed, 19 Jun 2024 17:45:15 +0000
Message-ID: <321055.c2179234559@nixpkgs.nixlore.dev>
In-Reply-To: <321055@nixpkgs.nixlore.dev>
References: <321055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321055#issuecomment-2179234559
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed the test fails, here's the log for reference

`
(finished: must succeed: echo password | bcachefs unlock -k session /dev/vdb1, in 0.70 seconds)
machine: must succeed: echo password | mount -t bcachefs /dev/vdb1:/dev/vdb2 /tmp/mnt
machine # [    6.710377] dhcpcd[664]: eth0: Router Advertisement from fe80::2
machine # [    6.710950] dhcpcd[664]: eth0: adding address fec0::5054:ff:fe12:3456/64
machine # [    6.712111] dhcpcd[664]: eth0: adding route to fec0::/64
machine # [    6.712579] dhcpcd[664]: eth0: adding default route via fe80::2
machine: output: ERROR - bcachefs::commands::mount: Fatal error: failed to verify passphrase

cleanup
kill machine (pid 9)
qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11)
(finished: cleanup, in 0.02 seconds)
Traceback (most recent call last):
  File "/nix/store/s4mmd0j5griaizximy55wdc75gpqiihi-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/s4mmd0j5griaizximy55wdc75gpqiihi-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/__init__.py", line 146, in main
    driver.run_tests()
  File "/nix/store/s4mmd0j5griaizximy55wdc75gpqiihi-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 166, in run_tests
    self.test_script()
  File "/nix/store/s4mmd0j5griaizximy55wdc75gpqiihi-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 158, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 5, in <module>
  File "/nix/store/s4mmd0j5griaizximy55wdc75gpqiihi-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/machine.py", line 611, in succeed
    raise Exception(f"command `{command}` failed (exit code {status})")
Exception: command `echo password | mount -t bcachefs /dev/vdb1:/dev/vdb2 /tmp/mnt` failed (exit code 1)
kill vlan (pid 7)
error: builder for '/nix/store/r9qfv8c94ca52iyx51v99jwd9kl19lc9-vm-test-run-bcachefs.drv' failed with exit code 1;
       last 25 log lines:
       > machine # [    6.710377] dhcpcd[664]: eth0: Router Advertisement from fe80::2
       > machine # [    6.710950] dhcpcd[664]: eth0: adding address fec0::5054:ff:fe12:3456/64
       > machine # [    6.712111] dhcpcd[664]: eth0: adding route to fec0::/64
       > machine # [    6.712579] dhcpcd[664]: eth0: adding default route via fe80::2
       > machine: output: ERROR - bcachefs::commands::mount: Fatal error: failed to verify passphrase
       >
       > cleanup
       > kill machine (pid 9)
       > qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11)
       > (finished: cleanup, in 0.02 seconds)
       > Traceback (most recent call last):
       >   File "/nix/store/s4mmd0j5griaizximy55wdc75gpqiihi-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
       >     sys.exit(main())
       >              ^^^^^^
       >   File "/nix/store/s4mmd0j5griaizximy55wdc75gpqiihi-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/__init__.py", line 146, in main
       >     driver.run_tests()
       >   File "/nix/store/s4mmd0j5griaizximy55wdc75gpqiihi-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 166, in run_tests
       >     self.test_script()
       >   File "/nix/store/s4mmd0j5griaizximy55wdc75gpqiihi-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 158, in test_script
       >     exec(self.tests, symbols, None)
       >   File "<string>", line 5, in <module>
       >   File "/nix/store/s4mmd0j5griaizximy55wdc75gpqiihi-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/machine.py", line 611, in succeed
       >     raise Exception(f"command `{command}` failed (exit code {status})")
       > Exception: command `echo password | mount -t bcachefs /dev/vdb1:/dev/vdb2 /tmp/mnt` failed (exit code 1)
       > kill vlan (pid 7)
       For full logs, run 'nix log /nix/store/r9qfv8c94ca52iyx51v99jwd9kl19lc9-vm-test-run-bcachefs.drv'.

`

I'll mark it as draft for now, although this works in my *unencrypted* system, merging this would probably break encrypted or more complex setups.
