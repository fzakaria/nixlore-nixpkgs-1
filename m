From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper is not in the user's timezone
Date: Fri, 14 Mar 2025 22:49:08 +0000
Message-ID: <309683.c2725943810@nixpkgs.nixlore.dev>
In-Reply-To: <309683@nixpkgs.nixlore.dev>
References: <309683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309683#issuecomment-2725943810
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jshcmpbll 
Stumbled across this and got curious. I'm on nixos + homemanager, and it looks like homemanager *does not* have a timezone config. For me, this is also done at the nixos config level, although interestingly, it produces the same mechanism as ubuntu, albeit with different FHS paths.

```fish
andy@nixos ~> timedatectl
               Local time: Fri 2025-03-14 15:26:42 PDT
           Universal time: Fri 2025-03-14 22:26:42 UTC
                 RTC time: Fri 2025-03-14 22:26:42
                Time zone: America/Los_Angeles (PDT, -0700)
System clock synchronized: yes
              NTP service: active
          RTC in local TZ: no
andy@nixos ~ [2]> ll /etc/localtime
lrwxrwxrwx - root 14 Mar 13:27 /etc/localtime -> /etc/zoneinfo/America/Los_Angeles
```

@samfundev do you get the same issue outside of homemanager, for example using `nix run nixpkgs#beeper` or `nix-shell -p beeper`?

Could have something to do with appimagerun working differently in nixos vs other distros.
