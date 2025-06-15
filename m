From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/bcachefs: init module for autoScrub
Date: Sun, 15 Jun 2025 18:49:57 +0000
Message-ID: <415614.c2974572244@nixpkgs.nixlore.dev>
In-Reply-To: <415614@nixpkgs.nixlore.dev>
References: <415614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415614#issuecomment-2974572244
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> systemctl status bcachefs-scrub--.service

Unfortunately `utils.escapeSystemdPath fs` escapes / too, so it ends up as null.

With [the fix applied](https://github.com/NixOS/nixpkgs/compare/66dffd58b612f81b3370bcad3b4ca5dec566e23c..f37da5de01d60e049983c9b5c32096b3f97e9fb6), it works now.

```
● bcachefs-scrub--.service - bcachefs scrub on /
     Loaded: loaded (/etc/systemd/system/bcachefs-scrub--.service; linked; preset: ignored)
     Active: activating (start) since Mon 2025-06-16 00:14:25 IST; 20s ago
        Job: 5855
 Invocation: 451cfc137f484f2395eff8abd7c7d93a
TriggeredBy: ● bcachefs-scrub--.timer
   Main PID: 124806 (bcachefs-scrub-)
         IP: 0B in, 0B out
         IO: 9.1M read, 0B written
      Tasks: 10 (limit: 17866)
     Memory: 5.5M (peak: 7M)
        CPU: 9ms
     CGroup: /system.slice/bcachefs-scrub--.service
             ├─124806 /nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash /nix/store/al5q20dr7rnzxdbwd8zbrwibgfai1dm5-unit-script-bcachefs-scrub---start/bin/b>
             └─124807 /nix/store/v29j0f4x4lqwh6aaxaqg181ahj2szzd1-bcachefs-tools-1.25.2/bin/bcachefs data scrub /

Jun 16 00:14:25 Ainz-NIX systemd[1]: Starting bcachefs scrub on /...
Jun 16 00:14:25 Ainz-NIX bcachefs-scrub---start[124807]: Starting scrub on 1 devices:  dm-0
Jun 16 00:14:25 Ainz-NIX bcachefs-scrub---start[124807]: device               checked   corrected uncorrected       total
~


❯  systemctl status bcachefs-scrub--.service 
○ bcachefs-scrub--.service - bcachefs scrub on /
     Loaded: loaded (/etc/systemd/system/bcachefs-scrub--.service; linked; preset: ignored)
     Active: inactive (dead) since Mon 2025-06-16 00:15:14 IST; 1min 29s ago
 Invocation: 451cfc137f484f2395eff8abd7c7d93a
TriggeredBy: ● bcachefs-scrub--.timer
    Process: 124806 ExecStart=/nix/store/al5q20dr7rnzxdbwd8zbrwibgfai1dm5-unit-script-bcachefs-scrub---start/bin/bcachefs-scrub---start (code=exited, status=0/SUCCESS)
   Main PID: 124806 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
         IO: 9.1M read, 0B written
   Mem peak: 7M
        CPU: 10ms

Jun 16 00:14:25 Ainz-NIX systemd[1]: Starting bcachefs scrub on /...
Jun 16 00:14:25 Ainz-NIX bcachefs-scrub---start[124807]: Starting scrub on 1 devices:  dm-0
Jun 16 00:14:25 Ainz-NIX bcachefs-scrub---start[124807]: device               checked   corrected uncorrected       total
Jun 16 00:15:14 Ainz-NIX bcachefs-scrub---start[124807]: [4.3K blob data]
Jun 16 00:15:14 Ainz-NIX systemd[1]: bcachefs-scrub--.service: Deactivated successfully.
Jun 16 00:15:14 Ainz-NIX systemd[1]: Finished bcachefs scrub on /.
Jun 16 00:15:14 Ainz-NIX systemd[1]: bcachefs-scrub--.service: Consumed 10ms CPU time, 7M memory peak, 9.1M read from disk.
```

Should be ready to be taken a look at.
