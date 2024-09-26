From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slackdump: init at 2.5.11
Date: Thu, 26 Sep 2024 23:51:06 +0000
Message-ID: <343156.c2378133161@nixpkgs.nixlore.dev>
In-Reply-To: <343156@nixpkgs.nixlore.dev>
References: <343156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343156#issuecomment-2378133161
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to be a problem with the temporary directories it needs. Other Go modules in this situation include `preCheck = "export HOME=(mktemp -d)";` to mitigate this.

```sh
--- FAIL: TestSession_saveUserCache (0.00s)
    users_test.go:58:
                Error Trace:    /private/tmp/nix-build-slackdump-2.5.11.drv-0/source/users_test.go:58
                Error:          Received unexpected error:
                                failed to create file /private/tmp/nix-build-slackdump-2.5.11.drv-0/TestSession_saveUserCache2167029744/001/test-UNIT.json: machineid: machineid: exec: "ioreg": executable file not found in $PATH
                Test:           TestSession_saveUserCache
    users_test.go:62: machineid: machineid: exec: "ioreg": executable file not found in $PATH
--- FAIL: TestSession_loadUserCache (0.00s)
    users_test.go:285: failed to create file /private/tmp/nix-build-slackdump-2.5.11.drv-0/TestSession_loadUserCache1141484034/001/2243689666-UNIT: machineid: machineid: exec: "ioreg": executable file not found in $PATH
--- FAIL: TestSession_GetUsers (0.00s)
    users_test.go:285: failed to create file /private/tmp/nix-build-slackdump-2.5.11.drv-0/TestSession_GetUsers2717688092/001/244034912-UNIT: machineid: machineid: exec: "ioreg": executable file not found in $PATH
2024/09/26 23:40:20 messages request #    1, fetched:    1 (threads: 0), total:        1 (speed: 26002.39/sec, avg: 25613.44/sec)
```
