From: "aidanmaney" <aidanmaney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Mon, 28 Oct 2024 01:01:30 +0000
Message-ID: <351516.c2440280211@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-2440280211
X-GitHub-Login: aidanmaney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That exact issue should be impossible without `capSysNice`. Can you post the exact logs you're getting?

I confirmed it launches fine without gamescope. Using these launch options — `LD_PRELOAD="" gamescope --backend wayland -W 3840 -H 2160 -w 3840 -h 2160 -b -e -s 1.67 --force-grab-cursor -r 144 --expose-wayland --adaptive-sync -- %command%` — I get the following output: 

```
Fossilize INFO: Setting autogroup scheduling.
pressure-vessel-wrap[8172]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[8172]: W: Found more than one possible libdrm data directory from provider
fsync: up and running.
Fossilize INFO: Setting autogroup scheduling.
Fossilize INFO: Setting autogroup scheduling.
chdir "/home/aidan/.local/share/Steam/steamapps/common/Deadlock"
ERROR: ld.so: object '/home/aidan/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Game Recording - would start recording game 1422450, but recording for this game is disabled
Adding process 8432 for gameID 1422450
*** stack smashing detected ***: terminated
Uploaded AppInterfaceStats to Steam
Game Recording - game stopped [gameid=1422450]
Removing process 8432 for gameID 1422450
```
