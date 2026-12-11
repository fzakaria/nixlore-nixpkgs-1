From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/forgejo: cannot enable the dump service without its timer
Date: Fri, 11 Dec 2026 19:52:33 +0000
Message-ID: <598118.c7632709514@nixpkgs.nixlore.dev>
In-Reply-To: <598118@nixpkgs.nixlore.dev>
References: <598118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598118#issuecomment-7632709514
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That route works for my restic setup, but the problem is broader than restic

`dump.enable` creates `forgejo-dump.service` and `forgejo-dump.timer` under one condition, and interval is a plain `types.str`, so "the service without the schedule" has no supported
spelling. Anyone who wants a dump on demand — restic reading the directory, restic command, a pre-backup hook, a manual start — then settles the schedule in the same breath, or overrides `systemd.timers.forgejo-dump.wantedBy` with `lib.mkForce [ ];` and keeps a timer that is still defined

interval as `types.nullOr types.str`, with the timer under `mkIf (cfg.dump.enable &&
cfg.dump.interval != null)`, keeps every existing configuration untouched
