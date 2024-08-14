From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option request: LACT systemd service
Date: Wed, 14 Aug 2024 12:22:23 +0000
Message-ID: <317544.c2288599741@nixpkgs.nixlore.dev>
In-Reply-To: <317544@nixpkgs.nixlore.dev>
References: <317544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317544#issuecomment-2288599741
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I use:
```
systemd.packages = with pkgs; [ lact ];
```
For `systemctl status lactd.service` I get:
```
○ lactd.service - AMDGPU Control Daemon
     Loaded: loaded (/etc/systemd/system/lactd.service; linked; preset: enabled)
     Active: inactive (dead)
```
and LACT runs in 'embedded' mode.
If I then try `sudo systemctl enable --now lactd` I get:
```
Failed to enable unit: File /etc/systemd/system/multi-user.target.wants/lactd.service: Read-only file system
```
When I try `systemctl status lactd.service` with the wiki script, I get:
```
● lactd.service - AMDGPU Control Daemon
     Loaded: loaded (/etc/systemd/system/lactd.service; enabled; preset: enable>
     Active: active (running) since Wed 2024-08-14 14:21:09 CEST; 18s ago
   Main PID: 5937 (.lact-wrapped)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
      Tasks: 3 (limit: 18955)
     Memory: 2.6M (peak: 11.1M)
        CPU: 56ms
     CGroup: /system.slice/lactd.service
             └─5937 /nix/store/hvb5b9ni2c2q2m1hs2b4dxwdpbnls997-lact-0.5.4/bin/
```
and LACT works fine.
