From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.59 -> 2.4.61
Date: Tue, 02 Jul 2024 20:42:57 +0000
Message-ID: <323805.r2154838965@nixpkgs.nixlore.dev>
In-Reply-To: <323805@nixpkgs.nixlore.dev>
References: <323805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323805#pullrequestreview-2154838965
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`apacheHttpd.tests.php` seems to be broken, the same test succeeds on the commit right before the change.
```
machine # [    6.661798] systemd[1]: Startup finished in 2.311s (kernel) + 4.348s (userspace) = 6.660s.
(finished: waiting for unit httpd.service, in 7.49 seconds)
machine: must succeed: curl -fvvv -s http://127.0.0.1:80/
machine # *   Trying 127.0.0.1:80...
machine # * Connected to 127.0.0.1 (127.0.0.1) port 80
machine # > GET / HTTP/1.1
machine # > Host: 127.0.0.1
machine # > User-Agent: curl/8.8.0
machine # > Accept: */*
machine # >
machine # * Request completely sent off
machine # < HTTP/1.1 200 OK
machine # < Date: Tue, 02 Jul 2024 20:42:32 GMT
machine # < Server: Apache/2.4.60 (Unix)
machine # < Last-Modified: Thu, 01 Jan 1970 00:00:01 GMT
machine # < ETag: "10-f4240"
machine # < Accept-Ranges: bytes
machine # < Content-Length: 16
machine # < Content-Type: application/x-httpd-php
machine # <
machine # { [16 bytes data]
machine # * Connection #0 to host 127.0.0.1 left intact
(finished: must succeed: curl -fvvv -s http://127.0.0.1:80/, in 0.05 seconds)
cleanup
kill machine (pid 7)
qemu-kvm: terminating on signal 15 from pid 4 (/nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11)
(finished: cleanup, in 0.02 seconds)
Traceback (most recent call last):
  File "/nix/store/sffpwqark4h2969lwniqicnfpzvqsmc7-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/sffpwqark4h2969lwniqicnfpzvqsmc7-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/__init__.py", line 146, in main
    driver.run_tests()
  File "/nix/store/sffpwqark4h2969lwniqicnfpzvqsmc7-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 166, in run_tests
    self.test_script()
  File "/nix/store/sffpwqark4h2969lwniqicnfpzvqsmc7-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 158, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 5, in <module>
AssertionError: PHP version not detected
kill vlan (pid 5)

```
