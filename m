From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Sun, 06 Oct 2024 17:41:32 +0000
Message-ID: <342961.c2395521358@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#issuecomment-2395521358
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
39/68 Tests.test_daemon_restart                                          FAIL            5.66s   exit status 1
```

Seems the test daemon failed to restart in `upower`

```
======================================================================
FAIL: test_daemon_restart (__main__.Tests.test_daemon_restart)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/build/../src/linux/integration-test.py", line 2558, in test_daemon_restart
    self.stop_daemon()
  File "/build/source/build/../src/linux/integration-test.py", line 239, in stop_daemon
    self.assertEqual(self.daemon.wait(timeout=5.0), 0)
AssertionError: -15 != 0

======================================================================
FAIL: test_daemon_restart (__main__.Tests.test_daemon_restart)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/build/../src/linux/integration-test.py", line 173, in tearDown
    self.stop_daemon()
  File "/build/source/build/../src/linux/integration-test.py", line 239, in stop_daemon
    self.assertEqual(self.daemon.wait(timeout=5.0), 0)
AssertionError: -15 != 0

----------------------------------------------------------------------
```
