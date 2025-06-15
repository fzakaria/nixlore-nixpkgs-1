From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/bcachefs: init module for autoScrub
Date: Sun, 15 Jun 2025 18:36:06 +0000
Message-ID: <415614.c2974535929@nixpkgs.nixlore.dev>
In-Reply-To: <415614@nixpkgs.nixlore.dev>
References: <415614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415614#issuecomment-2974535929
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with my configuration.

```log
❯  systemctl status bcachefs-scrub--.timer
● bcachefs-scrub--.timer - regular bcachefs scrub timer on /
     Loaded: loaded (/etc/systemd/system/bcachefs-scrub--.timer; enabled; preset: ignored)
     Active: active (waiting) since Mon 2025-06-16 00:04:17 IST; 31s ago
 Invocation: afe2f0fbe8f441e5ac80e729357ea36f
    Trigger: Tue 2025-07-01 00:00:00 IST; 2 weeks 0 days left
   Triggers: ● bcachefs-scrub--.service

Jun 16 00:04:17 Ainz-NIX systemd[1]: Started regular bcachefs scrub timer on /.


❯  systemctl status bcachefs-scrub--.service
○ bcachefs-scrub--.service - bcachefs scrub on /
     Loaded: loaded (/etc/systemd/system/bcachefs-scrub--.service; linked; preset: ignored)
     Active: inactive (dead)
TriggeredBy: ● bcachefs-scrub--.timer
```
