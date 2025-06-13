From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scx.full: 1.0.12 -> 1.0.13
Date: Fri, 13 Jun 2025 12:56:26 +0000
Message-ID: <416262.c2970307857@nixpkgs.nixlore.dev>
In-Reply-To: <416262@nixpkgs.nixlore.dev>
References: <416262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416262#issuecomment-2970307857
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I am getting some weird behaviour with `scx_central`, could you check on your end?

1st run:
```
❯  sudo ./result-bin/bin/scx_central
libbpf: struct_ops central_ops: member priv not found in kernel, skipping it as it's set to zero
[SEQ 0]
total   :        13    local:         0   queued:         0  lost:         0
timer   :        45 dispatch:        29 mismatch:        11 retry:         0
overflow:         0

DEBUG DUMP
================================================================================

chrome[120529] triggered exit kind 1024:
  runtime error (SCX_DSQ_LOCAL[_ON] cannot move migration disabled chrome[120529] from CPU 3 to 0)

Backtrace:
  task_can_run_on_remote_rq+0xfe/0x160
  dispatch_to_local_dsq+0x5f/0x210
  flush_dispatch_buf+0x140/0x190
  balance_one+0x1ed/0x530
  balance_scx+0x37/0x160
  prev_balance+0x43/0xc0
  __schedule+0x952/0x23d0
  schedule+0x27/0xd0
  schedule_timeout+0x87/0x110
  rcu_gp_fqs_loop+0x119/0xfb0
  rcu_gp_kthread+0xdb/0x1a0
  kthread+0xf9/0x240
  ret_from_fork+0x31/0x50
  ret_from_fork_asm+0x1a/0x30

CPU states
----------

CPU 0   : nr_run=1 flags=0x3 cpu_rel=0 ops_qseq=563241 pnt_seq=1030857
          curr=chrome[120529] class=ext_sched_class

 *R chrome[120529] +0ms
      scx_state/flags=3/0x5 dsq_flags=0x0 ops_state/qseq=0/0
      sticky/holding_cpu=-1/-1 dsq_id=(n/a)
      dsq_vtime=1161345731 slice=18446744073709551615 weight=244
      cpus=fff

    scx_dump_state+0x750/0xa50
    scx_ops_error_irq_workfn+0x46/0x50
    irq_work_run_list+0x50/0x90
    irq_work_run+0x18/0x50
    __sysvec_irq_work+0x1c/0xd0
    sysvec_irq_work+0x6c/0x90
    asm_sysvec_irq_work+0x1a/0x20
    finish_task_switch.isra.0+0xa2/0x2f0
    irqentry_exit_to_user_mode+0x1c1/0x220
    asm_sysvec_apic_timer_interrupt+0x1a/0x20

Event counters
--------------
              SCX_EV_SELECT_CPU_FALLBACK:                0
       SCX_EV_DISPATCH_LOCAL_DSQ_OFFLINE:                0
               SCX_EV_DISPATCH_KEEP_LAST:                0
                 SCX_EV_ENQ_SKIP_EXITING:                0
      SCX_EV_ENQ_SKIP_MIGRATION_DISABLED:                0
                    SCX_EV_ENQ_SLICE_DFL:                8
                  SCX_EV_BYPASS_DURATION:         45439946
                  SCX_EV_BYPASS_DISPATCH:                8
                  SCX_EV_BYPASS_ACTIVATE:                1

================================================================================

EXIT: runtime error (SCX_DSQ_LOCAL[_ON] cannot move migration disabled chrome[120529] from CPU 3 to 0)
```
2nd run:
```
[SEQ 96]
total   :    473028    local:      6358   queued:         0  lost:         0
timer   :     95914 dispatch:   1014634 mismatch:      1275 retry:         0
overflow:         0
[SEQ 97]
total   :    476328    local:      6411   queued:         0  lost:         0
timer   :     96912 dispatch:   1021117 mismatch:      1287 retry:         0
overflow:         0
[SEQ 98]
total   :    479587    local:      6437   queued:         0  lost:         0
timer   :     97911 dispatch:   1027805 mismatch:      1297 retry:         0
overflow:         0
[SEQ 99]
total   :    482710    local:      6475   queued:         0  lost:         0
timer   :     98909 dispatch:   1033958 mismatch:      1307 retry:         0
overflow:         0

DEBUG DUMP
================================================================================

threaded-ml[2760] triggered exit kind 1024:
  runtime error (SCX_DSQ_LOCAL[_ON] cannot move migration disabled threaded-ml[2760] from CPU 4 to 0)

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

CPU 0   : nr_run=1 flags=0x3 cpu_rel=0 ops_qseq=957449 pnt_seq=1053705
          curr=threaded-ml[2760] class=ext_sched_class

 *R threaded-ml[2760] +0ms
      scx_state/flags=3/0x5 dsq_flags=0x0 ops_state/qseq=0/0
      sticky/holding_cpu=-1/-1 dsq_id=(n/a)
      dsq_vtime=764103569 slice=0 weight=244
      cpus=fff

    scx_dump_state+0x750/0xa50
    scx_ops_error_irq_workfn+0x46/0x50
    irq_work_run_list+0x50/0x90
    irq_work_run+0x18/0x50
    __sysvec_irq_work+0x1c/0xd0
    sysvec_irq_work+0x6c/0x90
    asm_sysvec_irq_work+0x1a/0x20
    finish_task_switch.isra.0+0xa2/0x2f0
    preempt_schedule_thunk+0x16/0x30
    unix_write_space+0x5b/0x90
    sock_wfree+0x6a/0x1d0
    unix_destruct_scm+0x88/0xb0
    skb_release_head_state+0x32/0xa0
    consume_skb+0x30/0xe0
    unix_stream_read_generic+0xd27/0xe40
    unix_stream_recvmsg+0x95/0xa0
    ____sys_recvmsg+0x21d/0x230
    ___sys_recvmsg+0x14a/0x200
    __sys_recvmsg+0x82/0xe0
    do_syscall_64+0x82/0x7c0
    entry_SYSCALL_64_after_hwframe+0x76/0x7e

Event counters
--------------
              SCX_EV_SELECT_CPU_FALLBACK:                0
       SCX_EV_DISPATCH_LOCAL_DSQ_OFFLINE:                0
               SCX_EV_DISPATCH_KEEP_LAST:                0
                 SCX_EV_ENQ_SKIP_EXITING:                3
      SCX_EV_ENQ_SKIP_MIGRATION_DISABLED:               53
                    SCX_EV_ENQ_SLICE_DFL:               56
                  SCX_EV_BYPASS_DURATION:         44966551
                  SCX_EV_BYPASS_DISPATCH:                0
                  SCX_EV_BYPASS_ACTIVATE:                1

================================================================================

EXIT: runtime error (SCX_DSQ_LOCAL[_ON] cannot move migration disabled threaded-ml[2760] from CPU 4 to 0)
```
Looks like nixos tests are still passing, ie, not being affected.
