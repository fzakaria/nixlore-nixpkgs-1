From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: init at 4.0.0.30 (linux) / 4.0.0.5 (darwin)
Date: Sun, 10 Nov 2024 08:32:11 +0000
Message-ID: <354332.c2466640019@nixpkgs.nixlore.dev>
In-Reply-To: <354332@nixpkgs.nixlore.dev>
References: <354332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354332#issuecomment-2466640019
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still segfaults but fortunately at a different location now. Progress?
(EDIT: Never mind - it appears that the original segfault still occurs)
```console
(lldb) target create "./result/bin/wechat"
Current executable set to '/home/leah/coding/nixpkgs/result/bin/wechat' (x86_64).
(lldb) run
Process 1091167 launched: '/home/leah/coding/nixpkgs/result/bin/wechat' (x86_64)
Process 1091167 stopped
* thread #1, name = 'wechat', stop reason = exec
    frame #0: 0x00007ffff7fe2840 ld-linux-x86-64.so.2`_start
ld-linux-x86-64.so.2`_start:
->  0x7ffff7fe2840 <+0>: movq   %rsp, %rdi
    0x7ffff7fe2843 <+3>: callq  0x7ffff7fe3520 ; _dl_start

ld-linux-x86-64.so.2`_dl_start_user:
    0x7ffff7fe2848 <+0>: movq   %rax, %r12
    0x7ffff7fe284b <+3>: movq   %rsp, %r13
```
