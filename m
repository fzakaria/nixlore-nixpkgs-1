From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: init at 4.0.0.30 (linux) / 4.0.0.5 (darwin)
Date: Sat, 16 Nov 2024 11:29:42 +0000
Message-ID: <354332.c2480529982@nixpkgs.nixlore.dev>
In-Reply-To: <354332@nixpkgs.nixlore.dev>
References: <354332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354332#issuecomment-2480529982
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm, i may not be sufficiently familiar with lldb:
```
$ results/wechat-x86_64-linux/bin/wechat                  review-shell
[1]    2457353 IOT instruction (core dumped)  results/wechat-x86_64-linux/bin/wechat
$ lldb results/wechat-x86_64-linux/bin/wechat             review-shell
(lldb) target create "results/wechat-x86_64-linux/bin/wechat"
Current executable set to '/home/kiara/.cache/nixpkgs-review/pr-354332-1/results/wechat-x86_64-linux/bin/wechat' (x86_64).
(lldb) run
Process 2457575 launched: '/home/kiara/.cache/nixpkgs-review/pr-354332-1/results/wechat-x86_64-linux/bin/wechat' (x86_64)
Process 2457575 stopped
* thread #1, name = '.wechat-wrapped', stop reason = exec
    frame #0: 0x00007ffff7fe2840 ld-linux-x86-64.so.2`_start
ld-linux-x86-64.so.2`_start:
->  0x7ffff7fe2840 <+0>: movq   %rsp, %rdi
    0x7ffff7fe2843 <+3>: callq  0x7ffff7fe3520            ; _dl_start

ld-linux-x86-64.so.2`_dl_start_user:
    0x7ffff7fe2848 <+0>: movq   %rax, %r12
    0x7ffff7fe284b <+3>: movq   %rsp, %r13
(lldb) run
There is a running process, kill it and restart?: [Y/n] n
(lldb) continue
Process 2457575 resuming
Process 2457575 stopped
* thread #1, name = '.wechat-wrapped', stop reason = signal SIGABRT
    frame #0: 0x00007ffff6ca11fc libc.so.6`__pthread_kill_implementation + 268
libc.so.6`__pthread_kill_implementation:
->  0x7ffff6ca11fc <+268>: movl   %eax, %ebx
    0x7ffff6ca11fe <+270>: negl   %ebx
    0x7ffff6ca1200 <+272>: cmpl   $0xfffff000, %eax         ; imm = 0xFFFFF000
    0x7ffff6ca1205 <+277>: movl   $0x0, %eax
(lldb) continue
Process 2457575 resuming
Process 2457575 exited with status = -1 (0xffffffff) lost connection
(lldb) continue
error: Process must be launched.
```
