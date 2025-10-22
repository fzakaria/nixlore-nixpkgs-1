From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: softdep on nvidia-uvm fails with the open driver (breaks CUDA)
Date: Wed, 22 Oct 2025 08:14:21 +0000
Message-ID: <334180.c3431003434@nixpkgs.nixlore.dev>
In-Reply-To: <334180@nixpkgs.nixlore.dev>
References: <334180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334180#issuecomment-3431003434
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@amarshall](https://github.com/amarshall) [@hxtmdev](https://github.com/hxtmdev) any occurrences of `nvidia[_-]uvm` in the logs prior to the systemd unit starting?

Turns out the problem only occurs when leaving a docker container like vllm running through the suspend. When I stop it before the suspend, it's all working fine. I guess it just doesn't survive the suspend but still prevents a successful module reload afterwards?

After stopping the workload and reloading the module it's working again.

My original unit had `docker rm -f ...` before the reload 🙃

Log messages across the scenario above include
```
[  409.775718] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: Shader Program Header 11 Error                                                                                     
[  409.775722] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: Shader Program Header 18 Error                                                                                     
[  409.775842] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: ESR 0x405840=0xa0040800                                                                                            
[  409.775963] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: ESR 0x405848=0x80000000                                                                                            
[  409.777090] NVRM: Xid (PCI:0000:01:00): 13, pid=2380, name=X, Graphics Exception: channel 0x00000002, Class 0000ce97, Offset 00000000, Data 00000000                               
[  409.802595] NVRM: Xid (PCI:0000:01:00): 69, pid=2380, name=X, Class Error: channel 0x00000002, Class 0000902d, Offset 00000250, Data 0000562c, ErrorCode 0000000c                  
[ 1316.705903] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: Shader Program Header 11 Error                                                                                     
[ 1316.705937] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: Shader Program Header 18 Error                                                                                     
[ 1316.706059] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: ESR 0x405840=0xa0040800                                                                          
[ 1316.706181] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: ESR 0x405848=0x80000000  
[ 1316.707722] NVRM: Xid (PCI:0000:01:00): 13, pid=2380, name=X, Graphics Exception: channel 0x00000002, Class 0000ce97, Offset 00000000, Data 00000000
[ 1461.152754] NVRM: Xid (PCI:0000:01:00): 31, pid=12487, name=VLLM::EngineCor, channel 0x00000004, intr 00000000. MMU Fault: ENGINE GR_HOST0 HUBCLIENT_ESC0 faulted @ 0x2_00400000. F
ault is of type FAULT_PDE ACCESS_TYPE_VIRT_READ
[ 1461.155983] NVRM: Xid (PCI:0000:01:00): 31, pid=12487, name=VLLM::EngineCor, channel 0x0d000006, intr 00000000. MMU Fault: ENGINE CE4_PBDMA0 HUBCLIENT_ESC0 faulted @ 0x2_00418000.
 Fault is of type FAULT_PDE ACCESS_TYPE_VIRT_READ
[ 1461.826135] NVRM: Xid (PCI:0000:01:00): 31, pid=1473, name=systemd-modules, channel 0x0d000004, intr 00000000. MMU Fault: ENGINE CE4_PBDMA0 HUBCLIENT_ESC0 faulted @ 0x1_21010000. 
Fault is of type FAULT_PDE ACCESS_TYPE_VIRT_READ
[ 1461.826258] NVRM: nvGpuOpsReportFatalError: uvm encountered global fatal error 0x60, requiring os reboot to recover.
[ 1461.827146] NVRM: Xid (PCI:0000:01:00): 154, GPU recovery action changed from 0x0 (None) to 0x2 (Node Reboot Required)
[ 1461.882250] NVRM: nvGpuOpsReportFatalError: uvm encountered global fatal error 0x60, requiring os reboot to recover.
[ 1461.882256] NVRM: nvGpuOpsReportFatalError: uvm encountered global fatal error 0x60, requiring os reboot to recover.
[ 1461.882257] NVRM: nvGpuOpsReportFatalError: uvm encountered global fatal error 0x60, requiring os reboot to recover.
...
[ 1461.903633] Call Trace:                                                                                                                                                            
[ 1461.903635]  <TASK>                                                                                                                                                                
[ 1461.903636]  __kmem_cache_shutdown.cold+0xe6/0xeb                                                                                                                                  
[ 1461.903640]  kmem_cache_destroy+0x3f/0x150                                                                                                                                         
[ 1461.903644]  deinit_chunk_split_cache+0x7c/0xa0 [nvidia_uvm]
[ 1461.903713]  uvm_pmm_gpu_deinit.part.0+0x82/0xd0 [nvidia_uvm]
[ 1461.903758]  remove_gpu+0x1ed/0x3a0 [nvidia_uvm]
[ 1461.903801]  uvm_gpu_release_locked+0x22/0x60 [nvidia_uvm]                              
[ 1461.903844]  uvm_va_space_destroy+0x4af/0x520 [nvidia_uvm]
[ 1461.903888]  uvm_release.isra.0+0x74/0x170 [nvidia_uvm]
[ 1461.903927]  uvm_release_entry.part.0.isra.0+0x56/0xa0 [nvidia_uvm]
[ 1461.903967]  ? __memcg_slab_free_hook+0xf9/0x140
[ 1461.903968]  ? task_work_run+0x59/0x90
[ 1461.903970]  uvm_release_entry+0x29/0x30 [nvidia_uvm]
[ 1461.904009]  __fput+0xde/0x2a0
[ 1461.904010]  task_work_run+0x59/0x90
[ 1461.904011]  do_exit+0x30c/0xa80
[ 1461.904013]  do_group_exit+0x30/0x80
[ 1461.904014]  get_signal+0x880/0x880
[ 1461.904016]  arch_do_signal_or_restart+0x3b/0x240
[ 1461.904018]  syscall_exit_to_user_mode+0x176/0x1c0
[ 1461.904020]  do_syscall_64+0xc4/0x200
[ 1461.904021]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[ 1461.904023] RIP: 0033:0x7f6b12da5e2e
[ 1461.904041] Code: Unable to access opcode bytes at 0x7f6b12da5e04.
...
[ 1736.282947] /build/source/kernel-open/nvidia-uvm/uvm_kvmalloc.c:263 module nvidia_uvm func:alloc_internal has 128 allocated at module unload
...
[ 1736.283047] /build/source/kernel-open/nvidia-uvm/uvm_kvmalloc.c:262 module nvidia_uvm func:alloc_internal has 33408 allocated at module unload
...
[ 1736.283091] /build/source/kernel-open/common/inc/nv-linux.h:888 module nvidia_uvm func:nv_kmem_cache_zalloc has 5152 allocated at module unload
...
[ 1736.283135] nvidia_uvm: memory allocation(s) from the module still alive, cannot unload cleanly
```
