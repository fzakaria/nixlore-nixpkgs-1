From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Mon, 22 Jul 2024 04:40:40 +0000
Message-ID: <264126.c2242074417@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2242074417
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha. So the Singular Sage failures are a result of Singular running out of stack; initially I saw this backtrace and thought it was a bug in Singular:
```
(lldb) bt
* thread #1
  * frame #0: 0x0000000189deea60 libsystem_kernel.dylib`__pthread_kill + 8
    frame #1: 0x0000000189e26c20 libsystem_pthread.dylib`pthread_kill + 288
    frame #2: 0x0000000189d33ab4 libsystem_c.dylib`__abort + 136
    frame #3: 0x0000000189d24694 libsystem_c.dylib`__stack_chk_fail + 96
    frame #4: 0x0000000102f4d6f4 libsingular_resources-4.3.2.dylib`feResource(feResourceConfig_s*, int) + 900
```
But then I tried disabling just the `singular_version` doctests, and there were no problems. Well, it's quite unlikely there's a bug in something as simple as printing a version string... but that's one big string (7562 bytes on my machine)! Normally that has nothing to do with the stack, but because Singular uses their own allocator I'm not so sure. Long story short increasing the stack size causes the test to consistently pass without fail; it seems `ulimit` is sort of frowned upon in nixpkgs because it's not reproducible, but let me know if you have a better idea for this test.
