From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cernlib: 2006 -> 2024.06.12.0
Date: Tue, 03 Sep 2024 17:05:10 +0000
Message-ID: <336597.c2327025126@nixpkgs.nixlore.dev>
In-Reply-To: <336597@nixpkgs.nixlore.dev>
References: <336597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336597#issuecomment-2327025126
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
*** buffer overflow detected ***: terminated

Program received signal SIGABRT: Process abort signal.

Backtrace for this error:
#0  0x7ff84ca495bf in ???
#1  0x7ff84ca9b7dc in __pthread_kill_implementation
#2  0x7ff84ca49515 in raise
#3  0x7ff84ca31934 in abort
#4  0x7ff84ca327f2 in __libc_message_impl.cold
#5  0x7ff84cb25a58 in __GI___fortify_fail
#6  0x7ff84cb25373 in __GI___chk_fail
#7  0x7ff84ca621b1 in __printf_buffer_flush
#8  0x7ff84ca6266b in __printf_buffer_write
#9  0x7ff84ca6a876 in __printf_buffer
#10  0x7ff84ca86a04 in __vsprintf_internal
#11  0x7ff84cb26e10 in __GI___sprintf_chk
#12  0x442abe in fmhstc_
#13  0x4166be in fmhost_
#14  0x403513 in MAIN__
#15  0x40247e in main
IOT instruction (core dumped)  result/bin/fatsrv
```
Looks like one needs to disable hardening. **edit:** that doesn't help
