From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages_6_13.rtl8821ce
Date: Thu, 23 Jan 2025 22:08:03 +0000
Message-ID: <375432.c2611116942@nixpkgs.nixlore.dev>
In-Reply-To: <375432@nixpkgs.nixlore.dev>
References: <375432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375432#issuecomment-2611116942
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fixed that error but throws a different one now:
```
$ nix build -L "github:nixos/nixpkgs?ref=master#linuxPackages_6_13.rtl8821ce"
---------------stripped----------
rtl8821ce> make[1]: Entering directory '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build'
rtl8821ce> make[2]: Entering directory '/build/source'
rtl8821ce> mkdir: cannot create directory '/hal': Permission denied
rtl8821ce> mkdir: cannot create directory '/hal': Permission denied
rtl8821ce> mkdir: cannot create directory '/hal': Permission denied
---------------stripped----------
rtl8821ce> os_dep/linux/ioctl_cfg80211.c:9674:32: error: initialization of 'int (*)(struct wiphy *, struct net_device *, struct cfg80211_chan_def *)' from incompatible pointer type 'int (*)(struct wiphy *, struct cfg80211_chan_def *)' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
rtl8821ce>  9674 |         .set_monitor_channel = cfg80211_rtw_set_monitor_channel,
rtl8821ce>       |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
---------------stripped----------
```
