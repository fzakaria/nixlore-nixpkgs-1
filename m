From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_30: init 1.30.0+k3s1
Date: Sat, 11 May 2024 01:24:48 +0000
Message-ID: <310692.c2105432611@nixpkgs.nixlore.dev>
In-Reply-To: <310692@nixpkgs.nixlore.dev>
References: <310692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310692#issuecomment-2105432611
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`etcd` and `single-node` test suites run fine, but getting an error on the `multi-node` test suite:
```
 last 10 log lines:
       >     driver.run_tests()
       >   File "/nix/store/8xh4acg60sjkaj4mfdd2fncawd9grjw2-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 163, in run_tests
       >     self.test_script()
       >   File "/nix/store/8xh4acg60sjkaj4mfdd2fncawd9grjw2-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 155, in test_script
       >     exec(self.tests, symbols, None)
       >   File "<string>", line 15, in <module>
       >   File "/nix/store/8xh4acg60sjkaj4mfdd2fncawd9grjw2-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/machine.py", line 609, in succeed
       >     raise Exception(f"command `{command}` failed (exit code {status})")
       > Exception: command `/nix/store/z5y5j0p5hfm38svsh1rgwkj48wfm54ck-stream-pause | k3s ctr image import -` failed (exit code 1)
       > kill vlan (pid 7)
       For full logs, run 'nix log /nix/store/8z6856n748yhb5z5zmy66d0s2nmla75v-vm-test-run-k3s-1.30.0+k3s1-multi-node.drv'.
```
Packages otherwise build fine on x86_64 and aarch64.
