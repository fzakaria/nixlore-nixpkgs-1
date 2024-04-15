From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Mark ppc64 w/ ELFv2 as unsupported
Date: Mon, 15 Apr 2024 20:28:06 +0000
Message-ID: <295906.c2057747169@nixpkgs.nixlore.dev>
In-Reply-To: <295906@nixpkgs.nixlore.dev>
References: <295906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295906#issuecomment-2057747169
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with `hello`:

- Our glibc: Weird traces, SIGSEGV
- Our musl: Weird traces, Graceful error about Valgrind hitting an impossible situation it doesn't know how to handle
- Adélie's musl (patchelf'd in): No issues at all

Also tried:
- Applying all of Adélie's musl patches: No change
- Using the same GCC version as Adélie: No change
- Using Clang: No change

The graceful error:

```
MC_(get_otrack_shadow_offset)(ppc64)(off=44,sz=4)

Memcheck: mc_machine.c:403 (get_otrack_shadow_offset_wrk): the 'impossible' happened.

host stacktrace:
==4118==    at 0x58053514: show_sched_status_wrk (m_libcassert.c:406)
==4118==    by 0x580536E7: report_and_quit (m_libcassert.c:477)
==4118==    by 0x58053887: vgPlain_assert_fail (m_libcassert.c:543)
==4118==    by 0x5804285F: get_otrack_shadow_offset_wrk (mc_machine.c:403)
==4118==    by 0x5804285F: vgMemCheck_get_otrack_shadow_offset (mc_machine.c:97)
==4118==    by 0x58008BBB: mb_get_origin_for_guest_offset (mc_main.c:4618)
==4118==    by 0x58008BBB: mc_pre_reg_read (mc_main.c:4685)
==4118==    by 0x580E2BAB: vgSysWrap_generic_sys_read_before (syswrap-generic.c:4261)
==4118==    by 0x580D0E7B: vgPlain_client_syscall (syswrap-main.c:2240)
==4118==    by 0x580CAE37: handle_syscall (scheduler.c:1206)
==4118==    by 0x580CDFDB: vgPlain_scheduler (scheduler.c:1552)
==4118==    by 0x5812011B: thread_wrapper (syswrap-linux.c:102)
==4118==    by 0x5812011B: run_a_thread_NORETURN (syswrap-linux.c:155)

sched status:
  running_tid=1

Thread 1: status = VgTs_Runnable syscall 3 (lwpid 4118)
==4118==    at 0x407B2C0: ??? (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
==4118==    by 0x4069FC7: __syscall_cp (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
==4118==    by 0x407590F: read (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
==4118==    by 0x40780CB: map_library (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
==4118==    by 0x4078CFF: load_library (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
==4118==    by 0x4079F93: __dls3 (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
==4118==    by 0x407969B: __dls2b (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
==4118==    by 0x40795A7: __dls2 (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
==4118==    by 0x4076AF3: _dlstart_c (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
==4118==    by 0x407B313: ??? (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
client stack range: [0x1FFEFFF000 0x1FFF000FFF] client SP: 0x1FFEFFFA50
valgrind stack range: [0x1002CC4000 0x1002DC3FFF] top usage: 6576 of 1048576
```

Zero experience with Valgrind internals or POWER register details. AFAICT it's trying to identify what register that offset & size maps to, and comes up empty. 64-bit POWER ELF V2 specs say offset 44 is in the middle of an 8-byte general-purpose register, so bad offset & size. It *would* match GPR12 on 32-bit PowerPC… but I'm not sure how we could arrive there? Also, there's still the issue of all the memory error traces inside the libcs before this.

I'm really not sure what to make of all of this… Considering that for all intents and purposes, Nixpkgs' `valgrind` just doesn't seem to work for ELF V2 libcs from Nixpkgs, maybe marking it unsupported does makes the most sense here.
