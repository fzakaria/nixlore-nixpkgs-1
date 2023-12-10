From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add niceness options to restic
Date: Sun, 10 Dec 2023 05:53:36 +0000
Message-ID: <272610.c1848867534@nixpkgs.nixlore.dev>
In-Reply-To: <272610@nixpkgs.nixlore.dev>
References: <272610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272610#issuecomment-1848867534
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still trying to get the parameters right. I'm wondering if I'm not misunderstanding the values here.

So I've been using the systemd options, it looks like it's going to be better indeed. My PR could transform into just adding something like an `extraServiceConfig` option. Would that be a good idea?

Anyway, the result is having the following set in the systemd config:
```
IOSchedulingClass=best-effort
IOSchedulingPriority=7
Nice=15
```

And this is the output of `ps ax -o pid,ni,pri,pri_baz,class,cmd | grep "restic\|nextcloud"`:
```
    PID  NI PRI BAZ CLS CMD
  46757   0  19 120 TS  php-fpm: pool nextcloud
 154658  15   4 135 TS  /nix/store/fs02cbl7d2q651lpk4i50jp0abv6hi1v-restic-0.16.2/bin/restic backup ....
```
Nextcloud is nothing special here, I just knew this process was running.

So, niceness makes sense, it's 15. But what about PRI? It thought it should be higher than 4?

I'll investigate more on the command line but wanted to let you know where I'm struggling.
