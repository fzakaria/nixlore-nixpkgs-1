From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-bind-exporter: 0.7.0 -> 0.8.0
Date: Sun, 08 Dec 2024 15:46:02 +0000
Message-ID: <354165.c2526189433@nixpkgs.nixlore.dev>
In-Reply-To: <354165@nixpkgs.nixlore.dev>
References: <354165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354165#issuecomment-2526189433
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 354165`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-bind-exporter

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- prometheus-bind-exporter

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- prometheus-bind-exporter

---

the passthru test fails with:
```
       > bind: must succeed: curl -sSf http://localhost:9119/metrics | grep 'bind_query_recursions_total 0'
       > bind # [    7.513981] bind_exporter[848]: time=2024-12-08T15:44:27.175Z level=ERROR source=bind_exporter.go:448 msg="Couldn't retrieve BIND stats" err="unexpected status for \"http://localhost:8053/json/v1/server\": 404 No such URL"
       > bind: output:
       > cleanup
       > kill machine (pid 9)
       > qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3.12)
       > kill vlan (pid 7)
       > (finished: cleanup, in 0.02 seconds)
       > Traceback (most recent call last):
       >   File "/nix/store/ylz95zwxwfihzfwyv5pylkf92hn1yxd6-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
       >     sys.exit(main())
       >              ^^^^^^
       >   File "/nix/store/ylz95zwxwfihzfwyv5pylkf92hn1yxd6-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/__init__.py", line 146, in main
       >     driver.run_tests()
       >   File "/nix/store/ylz95zwxwfihzfwyv5pylkf92hn1yxd6-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/driver.py", line 174, in run_tests
       >     self.test_script()
       >   File "/nix/store/ylz95zwxwfihzfwyv5pylkf92hn1yxd6-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/driver.py", line 166, in test_script
       >     exec(self.tests, symbols, None)
       >   File "<string>", line 4, in <module>
       >   File "/nix/store/ylz95zwxwfihzfwyv5pylkf92hn1yxd6-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/machine.py", line 612, in succeed
       >     raise Exception(f"command `{command}` failed (exit code {status})")
       > Exception: command `curl -sSf http://localhost:9119/metrics | grep 'bind_query_recursions_total 0'` failed (exit code 1)
```
