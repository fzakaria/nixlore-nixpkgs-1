From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Thu, 30 Jan 2025 17:23:52 +0000
Message-ID: <368739.c2625117000@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2625117000
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @7c6f434c again,
It seems its the usual loop again! 😛

This time however just to give you a bit of context
i have given 27Gb for /nix now AND ITS STILL NOT ENOUGH?
Well however it was showing some different issue
Unfortunately i couldnt replicate it again
but as far as i remember it showed this error

`error: committing transaction: database or disk is full, database or disk is full (in '/nix/var/nix/db/db.sqlite')`

Since you asked [here](https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2577550511) on whether

> Yes, so your system profile is not too large… do you have a large user profile? Or is the large thing on `/` actually something else? (Is it a PostgreSQL database by any chance? Because there you also have migrations needing extra space…)

to which at that i replied with

> As for your other question I don't have PostgreSQL database anywhere (yet)

The yet has come and i use pgadmin which is the GUI version of PostgreSQL, 
Since you previously asked that and my error indicate db.sqlite i thought it might be good to mention this fact.

I tried to clear my store but i again cant 😥

```
sudo nix-collect-garbage -d
[sudo] password for Kihsir: 
removing old generations of profile /nix/var/nix/profiles/per-user/root/channels
error (ignored): error: writing to file: No space left on device
removing old generations of profile /nix/var/nix/profiles/system
error (ignored): error: writing to file: No space left on device
removing old generations of profile /nix/var/nix/profiles/per-user/root/channels
error (ignored): error: writing to file: No space left on device
Bus error
```

```
sudo nix-collect-garbage
Bus error
```

```
sudo nixos-rebuild switch 
building Nix...
/run/current-system/sw/bin/nixos-rebuild: line 216: 166507 Bus error               (core dumped) "$@"
/run/current-system/sw/bin/nixos-rebuild: line 216: 166517 Bus error               (core dumped) "$@"
warning: don't know how to get latest Nix
building the system configuration...
```

What does this bus error mean?
Why do i have bus error suddenly in the first place when i had this error before
`error: committing transaction: database or disk is full, database or disk is full (in '/nix/var/nix/db/db.sqlite')`?
my `/nix/var/nix/db` contains only 174.3 Mib i don't think it should be much error?
Why is my /nix again full to 27Gb when i was regularly doing `sudo nix-collect-garbage -d`? 😭
