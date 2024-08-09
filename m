From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Fri, 09 Aug 2024 19:16:04 +0000
Message-ID: <307068.c2278590274@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2278590274
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing a issue where systemd-oomd would activate in initrd and randomly kill processes like `systemd-journald` and `plymouth`.
The system does boot successfully most of the time, sometimes it fails. I am on 16Gigs of RAM, and this has started occurring after this reached unstable.

```log
$  sudo dmesg | grep oom
[  102.330084] kswapd0 invoked oom-killer: gfp_mask=0xcc0(GFP_KERNEL), order=0, oom_score_adj=0
[  102.330104]  oom_kill_process+0x203/0x2f0
[  102.330297] [  pid  ]   uid  tgid total_vm      rss rss_anon rss_file rss_shmem pgtables_bytes swapents oom_score_adj name
[  102.330309] [    963]   993   963     3645     1395        0     1395         0    73728      192          -900 systemd-oomd
[  102.330327] oom-kill:constraint=CONSTRAINT_NONE,nodemask=(null),cpuset=/,mems_allowed=0,global_oom,task_memcg=/system.slice/plymouth-start.service,task=plymouthd,pid=265,uid=0
[  102.330337] Out of memory: Killed process 265 (plymouthd) total-vm:115232kB, anon-rss:520kB, file-rss:11700kB, shmem-rss:0kB, UID:0 pgtables:128kB oom_score_adj:0
[  102.333497] kswapd0 invoked oom-killer: gfp_mask=0xcc0(GFP_KERNEL), order=0, oom_score_adj=0
[  102.333512]  oom_kill_process+0x203/0x2f0
[  102.333674] [  pid  ]   uid  tgid total_vm      rss rss_anon rss_file rss_shmem pgtables_bytes swapents oom_score_adj name
[  102.333685] [    963]   993   963     3645     1395        0     1395         0    73728      192          -900 systemd-oomd
[  102.333702] oom-kill:constraint=CONSTRAINT_NONE,nodemask=(null),cpuset=/,mems_allowed=0,global_oom,task_memcg=/system.slice/NetworkManager.service,task=NetworkManager,pid=980,uid=0
[  102.333723] Out of memory: Killed process 980 (NetworkManager) total-vm:329680kB, anon-rss:0kB, file-rss:11084kB, shmem-rss:0kB, UID:0 pgtables:152kB oom_score_adj:0
[  102.335620] kswapd0 invoked oom-killer: gfp_mask=0xcc0(GFP_KERNEL), order=0, oom_score_adj=0
[  102.335631]  oom_kill_process+0x203/0x2f0
[  102.335784] [  pid  ]   uid  tgid total_vm      rss rss_anon rss_file rss_shmem pgtables_bytes swapents oom_score_adj name
[  102.335794] [    963]   993   963     3645     1395        0     1395         0    73728      192          -900 systemd-oomd
[  102.335810] oom-kill:constraint=CONSTRAINT_NONE,nodemask=(null),cpuset=/,mems_allowed=0,global_oom,task_memcg=/system.slice/systemd-resolved.service,task=systemd-resolve,pid=964,uid=153
[  102.335818] Out of memory: Killed process 964 (systemd-resolve) total-vm:21596kB, anon-rss:3328kB, file-rss:9240kB, shmem-rss:0kB, UID:153 pgtables:84kB oom_score_adj:0
[  102.355076] kswapd0 invoked oom-killer: gfp_mask=0xcc0(GFP_KERNEL), order=0, oom_score_adj=0
[  102.355093]  oom_kill_process+0x203/0x2f0
[  102.355285] [  pid  ]   uid  tgid total_vm      rss rss_anon rss_file rss_shmem pgtables_bytes swapents oom_score_adj name
[  102.355296] [    963]   993   963     3645     1235        0     1235         0    73728      192          -900 systemd-oomd
[  102.355310] oom-kill:constraint=CONSTRAINT_NONE,nodemask=(null),cpuset=/,mems_allowed=0,global_oom,task_memcg=/system.slice/home-manager-masum.service,task=nix-build,pid=1005,uid=1001
[  102.355319] Out of memory: Killed process 1005 (nix-build) total-vm:449524kB, anon-rss:0kB, file-rss:4740kB, shmem-rss:0kB, UID:1001 pgtables:136kB oom_score_adj:0
[  104.467223] oom_reaper: reaped process 1005 (nix-build), now anon-rss:0kB, file-rss:304kB, shmem-rss:0kB
```
