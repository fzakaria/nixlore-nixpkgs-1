From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speakersafetyd: reapply 1.0.2 -> 1.1.2 bump, fix startup
Date: Sun, 29 Jun 2025 23:56:31 +0000
Message-ID: <420996.c3017294293@nixpkgs.nixlore.dev>
In-Reply-To: <420996@nixpkgs.nixlore.dev>
References: <420996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420996#issuecomment-3017294293
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bit annoying that all the commit history was squashed in the revert commit when only the upgrade to 1.1.2 due to https://github.com/AsahiLinux/speakersafetyd/commit/73a571a78651c931d0f179e3a9161f8738cb07c6 caused the package to not function.

Confirmed it runs on my MBA m1 (2020)

```shellsession
● speakersafetyd.service - Speaker Protection Daemon
     Loaded: loaded (/etc/systemd/system/speakersafetyd.service; linked; preset: ignored)
     Active: active (running) since Sun 2025-06-29 19:54:37 EDT; 6s ago
 Invocation: d0b10729702644d2a6bac71a04b9302f
   Main PID: 10418 (speakersafetyd)
         IP: 0B in, 0B out
         IO: 2.7M read, 0B written
      Tasks: 1 (limit: 9296)
     Memory: 2.1M (peak: 4.1M)
        CPU: 5ms
     CGroup: /system.slice/speakersafetyd.service
             └─10418 /nix/store/d79zb7saqfh13dqryrzkskv23gd3qkzi-speakersafetyd-1.1.2/bin/speakersafetyd -c /nix/stor>
Jun 29 19:54:37 jasi-asahi speakersafetyd[10418]: INFO  [speakersafetyd::types]   Peak power: 16.249273 W
Jun 29 19:54:37 jasi-asahi speakersafetyd[10418]: INFO  [speakersafetyd::types]   Min gain: -11.79 dB
Jun 29 19:54:37 jasi-asahi speakersafetyd[10418]: INFO  [speakersafetyd::types] Speaker [Right]:
Jun 29 19:54:37 jasi-asahi speakersafetyd[10418]: INFO  [speakersafetyd::types]   Group: 0
Jun 29 19:54:37 jasi-asahi speakersafetyd[10418]: INFO  [speakersafetyd::types]   Max temperature: 120.0 °C
Jun 29 19:54:37 jasi-asahi speakersafetyd[10418]: INFO  [speakersafetyd::types]   Amp gain: 16 dBV
Jun 29 19:54:37 jasi-asahi speakersafetyd[10418]: INFO  [speakersafetyd::types]   Max power: 1.08 W
Jun 29 19:54:37 jasi-asahi speakersafetyd[10418]: INFO  [speakersafetyd::types]   Peak power: 16.249273 W
Jun 29 19:54:37 jasi-asahi speakersafetyd[10418]: INFO  [speakersafetyd::types]   Min gain: -11.79 dB
Jun 29 19:54:37 jasi-asahi speakersafetyd[10418]: PCM rate: 8000..192000
~
```
