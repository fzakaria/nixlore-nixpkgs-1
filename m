From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resticprofile: 0.27.1 -> 0.28.0
Date: Mon, 26 Aug 2024 06:16:53 +0000
Message-ID: <336074.c2309409551@nixpkgs.nixlore.dev>
In-Reply-To: <336074@nixpkgs.nixlore.dev>
References: <336074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336074#issuecomment-2309409551
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails in checkphase.

```log
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok      github.com/creativeprojects/resticprofile       20.442s
ok      github.com/creativeprojects/resticprofile/calendar      0.076s
ok      github.com/creativeprojects/resticprofile/config        0.101s
ok      github.com/creativeprojects/resticprofile/config/jsonschema     0.110s
ok      github.com/creativeprojects/resticprofile/crond 0.129s
ok      github.com/creativeprojects/resticprofile/dial  0.002s
ok      github.com/creativeprojects/resticprofile/filesearch    0.005s
ok      github.com/creativeprojects/resticprofile/monitor/hook  1.018s
ok      github.com/creativeprojects/resticprofile/monitor/prom  0.007s
ok      github.com/creativeprojects/resticprofile/monitor/status        0.006s
ok      github.com/creativeprojects/resticprofile/platform      0.002s
--- FAIL: TestStartProcessWithPriority (0.39s)
    --- FAIL: TestStartProcessWithPriority/WithNormalPriority (0.09s)
        prority_test.go:18: cannot set process group priority, restic will run with the default priority: permission denied
        prority_test.go:25: Process ID: 16954, Group ID: 1
            Process Priority: 16, Group Priority: 16
            IOPriority: class = 3, value = 0
            
        prority_test.go:29: 
                Error Trace:    /build/source/priority/prority_test.go:29
                Error:          "Process ID: 16954, Group ID: 1\nProcess Priority: 16, Group Priority: 16\nIOPriority: class = 3, value = 0\n" does not contain "Process P>
                Test:           TestStartProcessWithPriority/WithNormalPriority
    --- FAIL: TestStartProcessWithPriority/WithLowerPriority (0.11s)
        prority_test.go:37: cannot set process group priority, restic will run with the default priority: permission denied
        prority_test.go:44: Process ID: 17075, Group ID: 1
            Process Priority: 13, Group Priority: 13
            IOPriority: class = 3, value = 0
            
        prority_test.go:48: 
                Error Trace:    /build/source/priority/prority_test.go:48
                Error:          "Process ID: 17075, Group ID: 1\nProcess Priority: 13, Group Priority: 13\nIOPriority: class = 3, value = 0\n" does not contain "Process P>
                Test:           TestStartProcessWithPriority/WithLowerPriority
FAIL
FAIL    github.com/creativeprojects/resticprofile/priority      0.392s
FAIL
```
