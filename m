From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add option neededForBoot
Date: Wed, 04 Dec 2024 06:17:30 +0000
Message-ID: <360092.c2516295217@nixpkgs.nixlore.dev>
In-Reply-To: <360092@nixpkgs.nixlore.dev>
References: <360092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360092#issuecomment-2516295217
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without udev rules status stays: `Active: inactive (dead)`

maybe i can trigger the service when device goes active?

or somehow add a udev rule when neededForBoot = true?

plugged-in (udev)
osh-0.24.0$ systemctl status network-addresses-enp193s0f3u1^J
● network-addresses-enp193s0f3u1.service - Address configuration of enp193s0f3u1
     Loaded: loaded (/etc/systemd/system/network-addresses-enp193s0f3u1.service; linked; preset: ignored)
     Active: active (exited) since Mon 2024-12-02 16:50:53 CST; 1 day 7h ago
 Invocation: debc9531984a4a5db3aec5a432a3cf6a
   Main PID: 368145 (code=exited, status=0/SUCCESS)
         IO: 0B read, 0B written
   Mem peak: 1.6M
        CPU: 27ms

Dec 02 16:50:53 amd systemd[1]: Starting Address configuration of enp193s0f3u1...
Dec 02 16:50:53 amd network-addresses-enp193s0f3u1-start[368145]: adding address 10.0.0.0/24... done
Dec 02 16:50:53 amd systemd[1]: Finished Address configuration of enp193s0f3u1.

unplugged (udev)
osh-0.24.0$ systemctl status network-addresses-enp193s0f3u1
○ network-addresses-enp193s0f3u1.service - Address configuration of enp193s0f3u1
     Loaded: loaded (/etc/systemd/system/network-addresses-enp193s0f3u1.service; linked; preset: ignored)
     Active: inactive (dead) since Wed 2024-12-04 00:09:31 CST; 1s ago
   Duration: 1d 7h 18min 38.343s
 Invocation: debc9531984a4a5db3aec5a432a3cf6a
    Process: 449182 ExecStop=/nix/store/cd9df2wmq576fs85q9hg4hwgii968w1h-unit-script-network-addresses-enp193s0f3u1-pre-stop/bin/network-addresses-enp193s0f3u1-pre-stop (code=exited, status=0>
   Main PID: 368145 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 1.5M
        CPU: 9ms

unplugged (no udev)
osh-0.24.0$ systemctl status network-addresses-enp193s0f3u1
○ network-addresses-enp193s0f3u1.service - Address configuration of enp193s0f3u1
     Loaded: loaded (/etc/systemd/system/network-addresses-enp193s0f3u1.service; linked; preset: ignored)
     Active: inactive (dead) since Wed 2024-12-04 00:10:51 CST; 1min 43s ago
   Duration: 1min 7.246s
 Invocation: b681473364854348a0b2d76db0450a4b
   Main PID: 449221 (code=exited, status=0/SUCCESS)
         IO: 0B read, 0B written
   Mem peak: 1.8M
        CPU: 9ms

plugged-in (no udev)
osh-0.24.0$ systemctl status network-addresses-enp193s0f3u1
○ network-addresses-enp193s0f3u1.service - Address configuration of enp193s0f3u1
     Loaded: loaded (/etc/systemd/system/network-addresses-enp193s0f3u1.service; linked; preset: ignored)
     Active: inactive (dead) since Wed 2024-12-04 00:10:51 CST; 2min 12s ago
   Duration: 1min 7.246s
 Invocation: b681473364854348a0b2d76db0450a4b
   Main PID: 449221 (code=exited, status=0/SUCCESS)
         IO: 0B read, 0B written
   Mem peak: 1.8M
        CPU: 9ms
