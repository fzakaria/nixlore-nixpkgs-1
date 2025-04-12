From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asitop -> macpm: fix python application build (Darwin-only) and migrate to maintained fork 'macpm'
Date: Sat, 12 Apr 2025 08:46:07 +0000
Message-ID: <397213.c2798741703@nixpkgs.nixlore.dev>
In-Reply-To: <397213@nixpkgs.nixlore.dev>
References: <397213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397213#issuecomment-2798741703
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though the build works fine, and the Changes look good, actually starting the app gives this error:
```
❯ git switch-pr 397213
remote: Enumerating objects: 11, done.
remote: Counting objects: 100% (5/5), done.
remote: Total 11 (delta 5), reused 5 (delta 5), pack-reused 6 (from 1)
Entpacke Objekte: 100% (11/11), 54.84 KiB | 468.00 KiB/s, fertig.
Von github.com:NixOS/nixpkgs
 * [neue Referenz]             refs/pull/397213/head -> pr/397213
Zu Branch 'pr/397213' gewechselt

~/C/P/n/nixpkgs  🌱 pr/397213 $  2s 
❯ nix run .#asitop

ASITOP - Performance monitoring CLI tool for Apple Silicon
You can update ASITOP by running `pip install asitop --upgrade`
Get help at `https://github.com/tlkh/asitop`
P.S. You are recommended to run ASITOP with `sudo asitop`


[1/3] Loading ASITOP



[2/3] Starting powermetrics process

Traceback (most recent call last):
  File "/nix/store/ra6fi8sqp1m8why0hidygqpj77z7yjrq-asitop-0.0.24/bin/.asitop-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/ra6fi8sqp1m8why0hidygqpj77z7yjrq-asitop-0.0.24/lib/python3.12/site-packages/asitop/asitop.py", line 147, in main
    powermetrics_process = run_powermetrics_process(timecode,
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ra6fi8sqp1m8why0hidygqpj77z7yjrq-asitop-0.0.24/lib/python3.12/site-packages/asitop/utils.py", line 51, in run_powermetrics_process
    os.remove(tmpf)
PermissionError: [Errno 13] Permission denied: '/tmp/asitop_powermetrics1744175879'
```
Same problem when trying to start from stable or unstable.

So... that doesn't seem to be a regression, but maybe something this should fix while we're at it?

Removing that directory lets asitop start once, but then the second time this error is back.

Permissions on that tmp file are strange:
```
❯ ll /tmp/asitop_powermetrics1744447463
Permissions Size User Date Modified Name
.rw-r--r--  191k root 12 Apr 10:44  /tmp/asitop_powermetrics1744447463
```
That file seems to be reused if available, but a new generated if it is deleted. ¿¿¿
