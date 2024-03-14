From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: remove hardcoded ntp servers
Date: Thu, 14 Mar 2024 17:55:40 +0000
Message-ID: <295927.c1998022164@nixpkgs.nixlore.dev>
In-Reply-To: <295927@nixpkgs.nixlore.dev>
References: <295927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295927#issuecomment-1998022164
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't do what you think it does.

If we don't specify `ntp-servers` system defaults to:


```
option('ntp-servers', type : 'string',
       description : 'space-separated list of default NTP servers',
       value : 'time1.google.com time2.google.com time3.google.com time4.google.com')
       ```
```

Note that the compile-time option is only used as a fallback in case there is no explicit ntp configuration. You can still configure alternatives.

So

> when systemd gets build and those can not be deleted nor changed with config options, which is not desirable.

is not true. If you specify a config; the fallback isn't used.


See https://github.com/systemd/systemd/blob/main/docs/DISTRO_PORTING.md#ntp-pool

> By default, systemd-timesyncd uses the Google Public NTP servers time[1-4].google.com, if no other NTP configuration is available. They serve time that uses a [leap second smear](https://developers.google.com/time/smear) and can be up to .5s off from servers that use stepped leap seconds.
> If you prefer to use leap second steps, please register your own vendor pool at ntp.org and make it the built-in default by passing -Dntp-servers= to meson. Registering vendor pools is [free](http://www.pool.ntp.org/en/vendors.html).
> Use -Dntp-servers= to direct systemd-timesyncd to different fallback NTP servers.
