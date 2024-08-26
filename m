From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rtl8821au
Date: Mon, 26 Aug 2024 09:26:09 +0000
Message-ID: <337431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337431
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *linuxPackages_latest.rtl8821au*

### Build log

```
/build/source/os_dep/linux/ioctl_cfg80211.c: In function 'rtw_cfg80211_ch_switch_notify':
/build/source/os_dep/linux/ioctl_cfg80211.c:469:17: error: too many arguments to function 'cfg80211_ch_switch_started_notify'
  469 |                 cfg80211_ch_switch_started_notify(adapter->pnetdev, &chdef, 0, 0, false, 0);
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/include/osdep_service_linux.h:98,
                 from /build/source/include/osdep_service.h:57,
                 from /build/source/include/drv_types.h:27,
                 from /build/source/os_dep/linux/ioctl_cfg80211.c:17:
/nix/store/fl1f0n8k4wa11wq636ms6gb7jf8cymd5-linux-6.10.6-dev/lib/modules/6.10.6/source/include/net/cfg80211.h:8843:6: note: declared here
 8843 | void cfg80211_ch_switch_started_notify(struct net_device *dev,
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/os_dep/linux/ioctl_cfg80211.c:488:9: error: too many arguments to function 'cfg80211_ch_switch_notify'
  488 |         cfg80211_ch_switch_notify(adapter->pnetdev, &chdef, 0, 0);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/fl1f0n8k4wa11wq636ms6gb7jf8cymd5-linux-6.10.6-dev/lib/modules/6.10.6/source/include/net/cfg80211.h:8827:6: note: declared here
 8827 | void cfg80211_ch_switch_notify(struct net_device *dev,
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~
  CC [M]  /build/source/hal/rtl8812a/rtl8812a_dm.o
  CC [M]  /build/source/hal/rtl8812a/rtl8812a_rxdesc.o
  CC [M]  /build/source/hal/rtl8812a/rtl8812a_cmd.o
make[3]: *** [/nix/store/fl1f0n8k4wa11wq636ms6gb7jf8cymd5-linux-6.10.6-dev/lib/modules/6.10.6/source/scripts/Makefile.build:244: /build/source/os_dep/linux/ioctl_cfg80211.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/fl1f0n8k4wa11wq636ms6gb7jf8cymd5-linux-6.10.6-dev/lib/modules/6.10.6/source/Makefile:1934: /build/source] Error 2
make[1]: *** [/nix/store/fl1f0n8k4wa11wq636ms6gb7jf8cymd5-linux-6.10.6-dev/lib/modules/6.10.6/source/Makefile:240: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/fl1f0n8k4wa11wq636ms6gb7jf8cymd5-linux-6.10.6-dev/lib/modules/6.10.6/build'
make: *** [Makefile:2498: modules] Error 2
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@plchldr 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.2, NixOS, 24.11 (Vicuna), 24.11.20240802.d049530`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(wedens): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/920a6ivyd50598z8djw9x3mr33gys0j5-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337431
