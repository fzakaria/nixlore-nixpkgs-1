From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [24.05] linux_testing_bcachefs: fully deprecate in favor of 'linux_testing'
Date: Fri, 08 Dec 2023 23:52:20 +0000
Message-ID: <268394.c1847982975@nixpkgs.nixlore.dev>
In-Reply-To: <268394@nixpkgs.nixlore.dev>
References: <268394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268394#issuecomment-1847982975
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched to this because `linux_testing_bcachefs` build fails right now on unstable.

I'm running an unencrypted array of 2 nvme ssd and 2 sata rust. Right now after reboot, I'm seeing a long-running rebalance task, but doesn't seem to affect performance.
```console
Dec 09 00:50:14 scheltopusix kernel: INFO: task bch-rebalance/f:610 blocked for more than 1105 seconds.
Dec 09 00:50:14 scheltopusix kernel:       Not tainted 6.7.0-rc4 #1-NixOS
Dec 09 00:50:14 scheltopusix kernel: "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
Dec 09 00:50:14 scheltopusix kernel: task:bch-rebalance/f state:D stack:0     pid:610   tgid:610   ppid:2      flags:0x00004000
Dec 09 00:50:14 scheltopusix kernel: Call Trace:
Dec 09 00:50:14 scheltopusix kernel:  <TASK>
Dec 09 00:50:14 scheltopusix kernel:  __schedule+0x375/0x13d0
....
```
I'll check back once that finishes.
