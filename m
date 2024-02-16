From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: k3s_1_27 -> k3s_1_28
Date: Fri, 16 Feb 2024 11:49:37 +0000
Message-ID: <287782.c1948247750@nixpkgs.nixlore.dev>
In-Reply-To: <287782@nixpkgs.nixlore.dev>
References: <287782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287782#issuecomment-1948247750
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass through tests are broken in CI.

![image](https://github.com/NixOS/nixpkgs/assets/5861043/92bdb218-29ea-4a44-a613-9e73671135e5)
```

       >     exec(self.tests, symbols, None)
       >   File "<string>", line 4, in <module>
       >   File "/nix/store/xbnrwrrmjmjzb6wg6z56wdblvydfq358-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/machine.py", line 469, in wait_for_unit
       >     retry(check_active, timeout)
       >   File "/nix/store/xbnrwrrmjmjzb6wg6z56wdblvydfq358-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/machine.py", line 134, in retry
       >     raise Exception(f"action timed out after {timeout} seconds")
       > Exception: action timed out after 900 seconds
       > kill vlan (pid 7)
       For full logs, run 'nix log /nix/store/gv3y300mfhb3ph89bkfccl64vlwqjwm2-vm-test-run-k3s-1.28.6+k3s1-multi-node.drv'.
error: build of '/nix/store/gv3y300mfhb3ph89bkfccl64vlwqjwm2-vm-test-run-k3s-1.28.6+k3s1-multi-node.drv', '/nix/store/xr15wlq6bllyapxpajpl095iylalrgxb-vm-test-run-k3s-1.28.6+k3s1-single-node.drv' failed
```
~~It builds this way:~~
~~nix build .#k3s.passthru.tests.single-node~~

~~Won't build this way:~~
~~nix build .#nixosTests.k3s.single-node~~

~~Would OfBorg understand as that? I need to check.~~

~~Likely something needs to be re-thought on this.~~

~~But a part from that issue with OfBorg. Tests on it's own are fine. So we should go ahead with this.
And maybe open another issue to fix the structure of how tests are being called.~~
