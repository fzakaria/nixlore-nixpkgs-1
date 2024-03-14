From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Thu, 14 Mar 2024 15:11:56 +0000
Message-ID: <287236.c1997686714@nixpkgs.nixlore.dev>
In-Reply-To: <287236@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#issuecomment-1997686714
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS test looks broken:
```
cleanup
kill machine (pid 9)
qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/3v2ch16fkl50i85n05h5ckss8pxx6836-python3-3.11.8/bin/python3.11)
(finished: cleanup, in 0.01 seconds)
Traceback (most recent call last):
  File "/nix/store/1nvy97rv9vcc9fz51yf4m6n1xn1pz43a-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/1nvy97rv9vcc9fz51yf4m6n1xn1pz43a-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/__init__.py", line 126, in main
    driver.run_tests()
  File "/nix/store/1nvy97rv9vcc9fz51yf4m6n1xn1pz43a-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 163, in run_tests
    self.test_script()
  File "/nix/store/1nvy97rv9vcc9fz51yf4m6n1xn1pz43a-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 155, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 2, in <module>
  File "/nix/store/1nvy97rv9vcc9fz51yf4m6n1xn1pz43a-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/machine.py", line 374, in wait_for_unit
    retry(check_active, timeout)
  File "/nix/store/1nvy97rv9vcc9fz51yf4m6n1xn1pz43a-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/machine.py", line 129, in retry
    if fn(False):
       ^^^^^^^^^
  File "/nix/store/1nvy97rv9vcc9fz51yf4m6n1xn1pz43a-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/machine.py", line 364, in check_active
    raise Exception(
Exception: unit "netbird-wt0.service" is inactive and there are no pending jobs
kill vlan (pid 7)
```
