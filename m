From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] k3s: use nixosTests.k3s as source reference for tests + minimal refactor
Date: Fri, 12 Jul 2024 19:54:17 +0000
Message-ID: <326575.c2226261088@nixpkgs.nixlore.dev>
In-Reply-To: <326575@nixpkgs.nixlore.dev>
References: <326575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326575#issuecomment-2226261088
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do get the error on the `auto-deploy` test.

Result of `nixpkgs-review pr 326575` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- k3s
- k3s_1_28
- k3s_1_29

Then running the tests in the nixpkgs-review copy of nixpkgs `nix build .#k3s.passthru.tests.auto-deploy`:
```
error: builder for '/nix/store/lr2dgfp9ylji1dyjl3d54is21m0g1msh-vm-test-run-k3s-1.30.2+k3s2-auto-deploy.drv' failed with exit code 1;
       last 10 log lines:
       >     driver.run_tests()
       >   File "/nix/store/vmq5v8zjpvb0zlvmqzvmx6c8960mpkhn-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/driver.py", line 166, in run_tests
       >     self.test_script()
       >   File "/nix/store/vmq5v8zjpvb0zlvmqzvmx6c8960mpkhn-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/driver.py", line 158, in test_script
       >     exec(self.tests, symbols, None)
       >   File "<string>", line 10, in <module>
       >   File "/nix/store/vmq5v8zjpvb0zlvmqzvmx6c8960mpkhn-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/machine.py", line 611, in succeed
       >     raise Exception(f"command `{command}` failed (exit code {status})")
       > Exception: command `crictl img | grep 'test\.local/pause'` failed (exit code 1)
       > kill vlan (pid 7)
       For full logs, run 'nix log /nix/store/lr2dgfp9ylji1dyjl3d54is21m0g1msh-vm-test-run-k3s-1.30.2+k3s2-auto-deploy.drv'.
```
Possibly just an issue in [the test check escapes?](https://github.com/NixOS/nixpkgs/blob/d23ae3502ab7d1c7c33f93673a0be9ebcc48ce27/nixos/tests/k3s/auto-deploy.nix#L112-L113), from further up in the logs:
```
<string>:10: SyntaxWarning: invalid escape sequence '\.'
<string>:11: SyntaxWarning: invalid escape sequence '\.'
```
