From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 5.4.1 -> 5.5.1
Date: Fri, 04 Apr 2025 14:26:09 +0000
Message-ID: <395569.c2778888624@nixpkgs.nixlore.dev>
In-Reply-To: <395569@nixpkgs.nixlore.dev>
References: <395569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395569#issuecomment-2778888624
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux test failure normal?
```bash
error: builder for '/nix/store/ndli7jfnzdcx48aip0m991iad467avc7-vm-test-run-oci-containers-podman.drv' failed with exit code 1;
       last 25 log lines:
       > podman # [ 1117.887267] veth0 (unregistering): left allmulticast mode
       > podman # [ 1117.888673] veth0 (unregistering): left promiscuous mode
       > podman # [ 1117.890536] podman0: port 1(veth0) entered disabled state
       > podman # [ 1120.042738] dhcpcd[753]: veth0: deleting address fe80::646b:5fff:fe72:86e7
       > podman # [ 1120.070784] dhcpcd[753]: veth0: deleting route to 169.254.0.0/16
       > podman: output:
       > cleanup
       > kill machine (pid 11)
       > qemu-system-aarch64: terminating on signal 15 from pid 8 (/nix/store/cxhrrsf7spcgdkrxmlbfzc1bh46rzf7w-python3-3.12.9/bin/python3.12)
       > kill vlan (pid 9)
       > (finished: cleanup, in 0.00 seconds)
       > Traceback (most recent call last):
       >   File "/nix/store/mj7c7b5kz5hx4zpqrg2ji1q2n76sdkrz-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
       >     sys.exit(main())
       >              ^^^^^^
       >   File "/nix/store/mj7c7b5kz5hx4zpqrg2ji1q2n76sdkrz-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/__init__.py", line 146, in main
       >     driver.run_tests()
       >   File "/nix/store/mj7c7b5kz5hx4zpqrg2ji1q2n76sdkrz-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/driver.py", line 174, in run_tests
       >     self.test_script()
       >   File "/nix/store/mj7c7b5kz5hx4zpqrg2ji1q2n76sdkrz-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/driver.py", line 166, in test_script
       >     exec(self.tests, symbols, None)
       >   File "<string>", line 8, in <module>
       >   File "/nix/store/mj7c7b5kz5hx4zpqrg2ji1q2n76sdkrz-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/machine.py", line 666, in succeed
       >     raise Exception(f"command `{command}` failed (exit code {status})")
       > Exception: command `systemctl stop podman-nginx.service` failed (exit code 124)
       For full logs, run 'nix log /nix/store/ndli7jfnzdcx48aip0m991iad467avc7-vm-test-run-oci-containers-podman.drv'.
