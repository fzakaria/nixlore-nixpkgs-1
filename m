From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl status reports system running "since" unix epochish (55 years ago)
Date: Fri, 26 Sep 2025 22:30:56 +0000
Message-ID: <394889.c3340692574@nixpkgs.nixlore.dev>
In-Reply-To: <394889@nixpkgs.nixlore.dev>
References: <394889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394889#issuecomment-3340692574
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is related, but the `uptime` from `coreutils` is broken for me:

```bash
$ nix shell nixpkgs#procps

$ uptime
 05:28:49 up 1 min,  2 users,  load average: 0.38, 0.21, 0.08

$ nix shell nixpkgs#coreutils

$ uptime
 05:29:33  up ???? days ??:??,  2 users,  load average: 0.58, 0.27, 0.11

$ cat /proc/uptime
209.96 3717.16
```
