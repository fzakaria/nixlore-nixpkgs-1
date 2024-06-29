From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting SDDM/KDE Plasma 6 on NVIDIA proprietary driver crashes
Date: Sat, 29 Jun 2024 18:27:41 +0000
Message-ID: <323396.c2198287487@nixpkgs.nixlore.dev>
In-Reply-To: <323396@nixpkgs.nixlore.dev>
References: <323396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323396#issuecomment-2198287487
X-GitHub-Login: opl-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this option does not exist.

You're right; corrected it.

> Have you enabled `hardware.nvidia.modesetting.enable`?

I think I tried it without any success, but I tried again anyway. Technically it does improve the situation and allows SDDM and KDE to start, but now I'm hitting other issues.

Using NVIDIA proprietary driver version 555.58 and their closed kernel module on kernel 6.9.7: On the first reboot SDDM froze, on the second reboot KDE froze after ~20 seconds. When I say "froze" I mean the system became so unresponsive even sysrq didn't work.

Since the third reboot SDDM and KDE start correctly, but Firefox keeps crashing within seconds. See table below.

| Boot No. | NVIDIA driver version | NVIDIA kernel module | Kernel version | Result |
| --- | --- | --- | --- | --- |
| 1 | 555.58 | closed | 6.9.7 | SDDM froze. |
| 2 | 555.58 | closed | 6.9.7 | KDE froze 20 seconds after logging in. |
| 3 | 555.58 | closed | 6.9.7 | Firefox crashes. |
| 4 | 555.58 | open | 6.9.7 | Firefox crashes. |
| 5 | 555.58 | open | 6.6.36 | Firefox crashes. |
