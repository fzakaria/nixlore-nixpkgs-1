From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add niceness options to restic
Date: Mon, 11 Dec 2023 05:25:01 +0000
Message-ID: <272610.c1849349213@nixpkgs.nixlore.dev>
In-Reply-To: <272610@nixpkgs.nixlore.dev>
References: <272610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272610#issuecomment-1849349213
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the links. The [commit](https://github.com/NixOS/nixpkgs/commit/ee8e993fd430ed80b1ea58b1b9b396270ade09a1) introducing the change had this message:

> The nix.daemonNiceLevel options allows for setting the nice level of the
Nix daemon process. On a modern Linux kernel with group scheduling the
nice level only affects threads relative to other threads in the same
task group (see sched(7)). Therefore this option has not the effect one
might expect.
> The options daemonCPUSchedPolicy and daemonIOSchedClass are introduced
and the daemonIONiceLevel option renamed to daemonIOSchedPrority for
consistency. These options allow for more effective control over CPU
and I/O scheduling.
> Instead of setting daemonNiceLevel to a high value to increase the
responsiveness of an interactive system during builds -- which would not
have the desired effect, as described above -- one could set both
daemonCPUSchedPolicy and daemonIOSchedClass to idle.

I'm not sure I understand TBH. Specifically:

> the nice level only affects threads relative to other threads in the same
task group (see sched(7)).

I'm not sure if this would produce unexpected results for restic. Also:

> Therefore this option has not the effect one might expect.

I don't know what to expect :sweat_smile:. From this [SO answer](https://stackoverflow.com/a/52501811/1013628), I presume what wasn't clear before the commit was that with nice, a lower number means a higher priority, while with the "sched" priority, the higher the number the higher the priority. It is more intuitive indeed.

@illdefined Hello :wave: I'm pinging you on this PR because of your work on [this commit](https://github.com/NixOS/nixpkgs/commit/ee8e993fd430ed80b1ea58b1b9b396270ade09a1). Could you elaborate on why you switched from `nice` to `sched` for CPU scheduling? I think I understand you wanted a more intuitive relationship with the priority numbers where higher number means higher priority. Is there more to it though? Also, I don't understand how nice values affecting threads relative to other threads in the same task group can lead to weird behaviors. Thanks :)

Btw, I wasn't printing `ionice` values at all. Here is a test that shows `nice` and `ionice` values correctly: (btw if you're wondering what the hell I'm doing with the pipes in there, I actually can't use `$!` to get the pid because in the case of `nice` followed by `ionice`, I can't get the pid of the nested command, I get the pid of `ionice`)
```
$ sleep 2 & pid=$(ps ax -o pid,cmd | grep sleep | grep -v grep | cut -f 2 -d ' '); ionice -p $pid; ps ax -o pid,ni,cmd -q $pid
[1] 716508
none: prio 0
    PID  NI CMD
 716508   0 sleep 2

nice -n 19 sleep 2 & pid=$(ps ax -o pid,cmd | grep sleep | grep -v grep | cut -f 2 -d ' '); ionice -p $pid; ps ax -o pid,ni,cmd -q $pid
[1] 716498
none: prio 0
    PID  NI CMD
 716498  19 sleep 2

ionice -c 2 -n 7 sleep 2 & pid=$(ps ax -o pid,cmd | grep sleep | grep -v grep | cut -f 2 -d ' '); ionice -p $pid; ps ax -o pid,ni,cmd -q $pid
best-effort: prio 7
    PID  NI CMD
 716486   0 sleep 2

nice -n 19 ionice -c 2 -n 7 sleep 2 & pid=$(ps ax -o pid,cmd | grep sleep | grep -v grep | cut -f 2 -d ' '); ionice -p $pid; ps ax -o pid,ni,cmd -q $pid
[2] 716476
best-effort: prio 7
    PID  NI CMD
 716476  19 sleep 2
```

In conclusion, using the systemd options works. I'm just not sure if we should pick `Nice=` or `CPUSchedulingPolicy=`.
