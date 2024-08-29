From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's out-of-memory killer (`oomd`) is turned on, despite kernel OoM killer (`mglru`) also being enabled on kernels past 6.2 (NixOS 24.05+)
Date: Thu, 29 Aug 2024 14:09:27 +0000
Message-ID: <338175.c2317784716@nixpkgs.nixlore.dev>
In-Reply-To: <338175@nixpkgs.nixlore.dev>
References: <338175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338175#issuecomment-2317784716
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt 
Err.. why is this closed without explanation?

`systemd--oomd`
- works via `cgroupv2` and has a tendency to kill process groups instead of singular runaway processes, which negates the more precise way MGLRU does it
- `systemd-oomd` runs in userspace, it can be starved of memory and not make progress
- It uses Pressure Stall Information, but PSI thresholds should be finetuned per-system. NixOS also doesn't expose PSI configuration

Running `systemd-oomd` is counterproductive for `mglru`.
In a case where `systemd-oomd` kicks in before `mglru` you might lose an entire process group instead of a singular process, whereas `mglru` woud still be likely to have saved you, especially with `min_ttl_ms` higher than `0` (noted though: `min_ttl_ms` currently also isn't exposed via nixOS, needs to be set via a systemd unit file).
Conversely, if `mglru` kills a process before `systemd-oomd` (unlikely, but who knows), you.. prevented out-of-memory slightly more aggressively.
