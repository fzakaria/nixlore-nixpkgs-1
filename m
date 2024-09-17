From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `steam-run` fails to start Team Fortress 2 dedicated server (regression)
Date: Tue, 17 Sep 2024 10:58:15 +0000
Message-ID: <342481.c2355333182@nixpkgs.nixlore.dev>
In-Reply-To: <342481@nixpkgs.nixlore.dev>
References: <342481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342481#issuecomment-2355333182
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, just as I thought:
```
$ steamcmd +app_run 232250
[  0%] Checking for available updates...
[----] Verifying installation...
UpdateUI: skip show logoSteam Console Client (c) Valve Corporation - version 1726260406
-- type 'quit' to exit --
Loading Steam API...IPC function call IClientUtils::GetSteamRealm took too long: 84 msec
OK
ERROR! AppId 232250 launch failed (Missing configuration)
```
So you can't really use steamcmd for this.
