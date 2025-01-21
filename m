From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [egl, nvidia] `osu-lazer` returns `libEGL warning: egl: failed to create dri2 screen`
Date: Tue, 21 Jan 2025 23:18:25 +0000
Message-ID: <372135.c2605937157@nixpkgs.nixlore.dev>
In-Reply-To: <372135@nixpkgs.nixlore.dev>
References: <372135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372135#issuecomment-2605937157
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this is not an issue with osu!lazer itself. The same issue is present with `losslesscut`. Launching it gives me these logs:
```
[475999:0121/231634.790980:ERROR:gpu_process_host.cc(1002)] GPU process exited unexpectedly: exit_code=134
libEGL warning: egl: failed to create dri2 screen
Fatal glibc error: tpp.c:83 (__pthread_tpp_change_priority): assertion failed: new_prio == -1 || (new_prio >= fifo_min_prio && new_prio <= fifo_max_prio)
[475999:0121/231635.102732:ERROR:gpu_process_host.cc(1002)] GPU process exited unexpectedly: exit_code=134
libEGL warning: egl: failed to create dri2 screen
Fatal glibc error: tpp.c:83 (__pthread_tpp_change_priority): assertion failed: new_prio == -1 || (new_prio >= fifo_min_prio && new_prio <= fifo_max_prio)
[475999:0121/231635.396956:ERROR:gpu_process_host.cc(1002)] GPU process exited unexpectedly: exit_code=134
```
Adding the flag `--ozone-platform=x11` makes the issues go away.
