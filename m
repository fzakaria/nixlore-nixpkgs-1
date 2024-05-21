From: "wuyoli" <wuyoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.39.1 -> 0.40.0; hyprwayland-scanner: init at 0.3.4
Date: Tue, 21 May 2024 17:21:33 +0000
Message-ID: <309075.c2123094617@nixpkgs.nixlore.dev>
In-Reply-To: <309075@nixpkgs.nixlore.dev>
References: <309075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309075#issuecomment-2123094617
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This crashes my hyprland when using it with nouveau and moving my cursor to the top of the screen.
Additionally this creates a mismatch between a cursor and its hotspots (https://github.com/hyprwm/Hyprland/issues/6117)

here the logs from one of the crashes:
```
May 21 18:35:14 gravitas kernel: nouveau 0000:01:00.0: .Hyprland-wrapp[13615]: fail ttm_validate
May 21 18:35:14 gravitas kernel: nouveau 0000:01:00.0: .Hyprland-wrapp[13615]: validating bo list
May 21 18:35:14 gravitas kernel: nouveau 0000:01:00.0: .Hyprland-wrapp[13615]: validate: -22
May 21 18:35:14 gravitas kernel: nouveau 0000:01:00.0: .Hyprland-wrapp[13615]: fail ttm_validate
May 21 18:35:14 gravitas kernel: nouveau 0000:01:00.0: .Hyprland-wrapp[13615]: validating bo list
May 21 18:35:14 gravitas kernel: nouveau 0000:01:00.0: .Hyprland-wrapp[13615]: validate: -22
May 21 18:35:14 gravitas kernel: nouveau 0000:01:00.0: fifo: fault 00 [READ] at 000000000f286000 engine 00 [GR] client 01 [GPC0/T1_0] reason 02 [PTE]>
May 21 18:35:14 gravitas kernel: nouveau 0000:01:00.0: fifo:000000:0004:[.Hyprland-wrapp[13615]] rc scheduled
May 21 18:35:14 gravitas kernel: nouveau 0000:01:00.0: fifo:000000: rc scheduled
May 21 18:35:14 gravitas kernel: nouveau 0000:01:00.0: gr: TRAP ch 4 [007fa10000 .Hyprland-wrapp[13615]]
May 21 18:35:14 gravitas kernel: nouveau 0000:01:00.0: gr: GPC0/TPC0/TEX: 80000049
May 21 18:35:14 gravitas kernel: nouveau 0000:01:00.0: gr: GPC0/TPC1/TEX: 80000049
May 21 18:35:14 gravitas kernel: nouveau 0000:01:00.0: gr: GPC1/TPC0/TEX: 80000049
May 21 18:35:14 gravitas kernel: nouveau 0000:01:00.0: fifo:000000:0004:0004:[.Hyprland-wrapp[13615]] errored - disabling channel
May 21 18:35:14 gravitas kernel: nouveau 0000:01:00.0: .Hyprland-wrapp[13615]: channel 4 killed!
May 21 18:35:14 gravitas systemd[1]: Started Process Core Dump (PID 18160/UID 0).
```
