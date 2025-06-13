From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scx.full: 1.0.12 -> 1.0.13
Date: Fri, 13 Jun 2025 13:19:41 +0000
Message-ID: <416262.c2970375414@nixpkgs.nixlore.dev>
In-Reply-To: <416262@nixpkgs.nixlore.dev>
References: <416262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416262#issuecomment-2970375414
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I remember this working fine when I tested the PR for 1.0.12. Perhaps something changed in the kernel implementation of `scx`?

Logs from 1.0.12.
```
total   :    588437    local:     11354   queued:         0  lost:         0
timer   :    182796 dispatch:   1572277 mismatch:      2175 retry:         0
overflow:         0
[SEQ 184]
total   :    594908    local:     11407   queued:         0  lost:         0
timer   :    183795 dispatch:   1589391 mismatch:      2190 retry:         0
overflow:         0
[SEQ 185]
total   :    598416    local:     11449   queued:         0  lost:         0
timer   :    184794 dispatch:   1598695 mismatch:      2202 retry:         0
overflow:         0
[SEQ 186]
total   :    607791    local:     11585   queued:         0  lost:         0
timer   :    185792 dispatch:   1621502 mismatch:      2211 retry:         0
overflow:         0

DEBUG DUMP
================================================================================

chrome[2870] triggered exit kind 1024:
  runtime error (SCX_DSQ_LOCAL[_ON] cannot move migration disabled chrome[2870] from CPU 4 to 0)

Backtrace:
  task_can_run_on_remote_rq+0xfe/0x160
  dispatch_to_local_dsq+0x5f/0x210
  flush_dispatch_buf+0x140/0x190
  balance_one+0x1ed/0x530
  balance_scx+0x37/0x160
  prev_balance+0x43/0xc0
  __schedule+0x952/0x23d0
  schedule_idle+0x23/0x40
  cpu_startup_entry+0x29/0x30
  rest_init+0xcc/0xd0
  start_kernel+0x989/0x990
  x86_64_start_reservations+0x24/0x30
  x86_64_start_kernel+0x95/0xa0
  common_startup_64+0x13e/0x141

CPU states
----------

CPU 0   : nr_run=2 flags=0x3 cpu_rel=0 ops_qseq=1859240 pnt_seq=1317678
          curr=chrome[2870] class=ext_sched_class
  idle_to_kick   : 002

 *R chrome[2870] +0ms
      scx_state/flags=3/0x5 dsq_flags=0x0 ops_state/qseq=0/0
      sticky/holding_cpu=-1/-1 dsq_id=(n/a)
      dsq_vtime=17379802818 slice=0 weight=244
      cpus=fff

    scx_dump_state+0x750/0xa50
    scx_ops_error_irq_workfn+0x46/0x50
    irq_work_run_list+0x50/0x90
    irq_work_run+0x18/0x50
    __sysvec_irq_work+0x1c/0xd0
    sysvec_irq_work+0x6c/0x90
    asm_sysvec_irq_work+0x1a/0x20
    finish_task_switch.isra.0+0xa2/0x2f0
    asm_sysvec_apic_timer_interrupt+0x1a/0x20
    amdgpu_ttm_clear_buffer+0x7ae/0x7f0 [amdgpu]
    amdgpu_bo_create+0x451/0x520 [amdgpu]
    amdgpu_bo_create_user+0x3d/0x70 [amdgpu]
    amdgpu_gem_create_ioctl+0x17c/0x3d0 [amdgpu]
    drm_ioctl_kernel+0xb3/0x110
    drm_ioctl+0x294/0x500
    amdgpu_drm_ioctl+0x4b/0x90 [amdgpu]
    __x64_sys_ioctl+0xa0/0xe0
    do_syscall_64+0x82/0x7c0
    entry_SYSCALL_64_after_hwframe+0x76/0x7e

  R kworker/u48:2[135205] +0ms
      scx_state/flags=3/0x9 dsq_flags=0x0 ops_state/qseq=2/1859239
      sticky/holding_cpu=-1/-1 dsq_id=(n/a)
      dsq_vtime=12319911429 slice=18446744073709551615 weight=100
      cpus=fff

    kthread+0xf9/0x240
    ret_from_fork+0x31/0x50
    ret_from_fork_asm+0x1a/0x30

Event counters
--------------
              SCX_EV_SELECT_CPU_FALLBACK:                0
       SCX_EV_DISPATCH_LOCAL_DSQ_OFFLINE:                0
               SCX_EV_DISPATCH_KEEP_LAST:                0
                 SCX_EV_ENQ_SKIP_EXITING:             1676
      SCX_EV_ENQ_SKIP_MIGRATION_DISABLED:               45
                    SCX_EV_ENQ_SLICE_DFL:             1723
                  SCX_EV_BYPASS_DURATION:         53769036
                  SCX_EV_BYPASS_DISPATCH:                2
                  SCX_EV_BYPASS_ACTIVATE:                1

================================================================================

EXIT: runtime error (SCX_DSQ_LOCAL[_ON] cannot move migration disabled chrome[2870] from CPU 4 to 0)
```
uname output.
```
❯  uname -a
Linux Ainz-NIX 6.15.1-cachyos #1-NixOS SMP PREEMPT_DYNAMIC Wed Jun  4 12:46:27 UTC 2025 x86_64 GNU/Linux
```
