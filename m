From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add niceness options to restic
Date: Mon, 11 Dec 2023 10:09:49 +0000
Message-ID: <272610.c1849731556@nixpkgs.nixlore.dev>
In-Reply-To: <272610@nixpkgs.nixlore.dev>
References: <272610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272610#issuecomment-1849731556
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @illdefined Hello 👋 I'm pinging you on this PR because of your work on [this commit](https://github.com/NixOS/nixpkgs/commit/ee8e993fd430ed80b1ea58b1b9b396270ade09a1). Could you elaborate on why you switched from `nice` to `sched` for CPU scheduling? I think I understand you wanted a more intuitive relationship with the priority numbers where higher number means higher priority. Is there more to it though? Also, I don't understand how nice values affecting threads relative to other threads in the same task group can lead to weird behaviors. Thanks :)
> 
> Btw, I wasn't printing `ionice` values at all. Here is a test that shows `nice` and `ionice` values correctly: (btw if you're wondering what the hell I'm doing with the pipes in there, I actually can't use `$!` to get the pid because in the case of `nice` followed by `ionice`, I can't get the pid of the nested command, I get the pid of `ionice`)
> 
> ```
> $ sleep 2 & pid=$(ps ax -o pid,cmd | grep sleep | grep -v grep | cut -f 2 -d ' '); ionice -p $pid; ps ax -o pid,ni,cmd -q $pid
> [1] 716508
> none: prio 0
>     PID  NI CMD
>  716508   0 sleep 2
> 
> nice -n 19 sleep 2 & pid=$(ps ax -o pid,cmd | grep sleep | grep -v grep | cut -f 2 -d ' '); ionice -p $pid; ps ax -o pid,ni,cmd -q $pid
> [1] 716498
> none: prio 0
>     PID  NI CMD
>  716498  19 sleep 2
> 
> ionice -c 2 -n 7 sleep 2 & pid=$(ps ax -o pid,cmd | grep sleep | grep -v grep | cut -f 2 -d ' '); ionice -p $pid; ps ax -o pid,ni,cmd -q $pid
> best-effort: prio 7
>     PID  NI CMD
>  716486   0 sleep 2
> 
> nice -n 19 ionice -c 2 -n 7 sleep 2 & pid=$(ps ax -o pid,cmd | grep sleep | grep -v grep | cut -f 2 -d ' '); ionice -p $pid; ps ax -o pid,ni,cmd -q $pid
> [2] 716476
> best-effort: prio 7
>     PID  NI CMD
>  716476  19 sleep 2
> ```
> 
> In conclusion, using the systemd options works. I'm just not sure if we should pick `Nice=` or `CPUSchedulingPolicy=`.

I think you misunderstand. The nice value gets applied but it does not have the effect you might suspect.

Before group scheduling the nice value would affect the scheduling priority of a task globally. When competing for CPU time, a task with a lower nice value would receive more of it than any other task on the same system with a greater nice value.

But that is no longer the case on most modern Linux systems. With group scheduling, the nice value only affects the scheduling of tasks relative to others in the same task group.

Imagine that you have two single‐threaded processes, one with a nice value of 19 and another one with -20. When both are requiring CPU time, one would expect the one with a lower nice value to receive a lot more CPU time than the one with the greater nice value. But that is only the case if they happen to be in the same task group. If they are in different task groups, they will receive the same amount of CPU time, irrespective of their nice values.

If you are unfamiliar with group scheduling, I suggest you read the section _The nice value and group scheduling_ in the `sched(7)` man page to ensure you understand if adjusting the nice value really has the effect you expect it to have.
