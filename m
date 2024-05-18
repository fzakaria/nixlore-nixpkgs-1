From: "Kraust" <Kraust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 80211au fails to compile on linuxPackages_latest
Date: Sat, 18 May 2024 00:48:06 +0000
Message-ID: <312560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312560
X-GitHub-Login: Kraust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When compiling unstable with 8812au and linuxPackages_latest

```
/build/source/os_dep/linux/ioctl_cfg80211.c: In function 'rtw_cfg80211_ch_switch_notify':
/build/source/os_dep/linux/ioctl_cfg80211.c:469:17: error: too many arguments to function 'cfg80211_ch_switch_started_notify'
  469 |                 cfg80211_ch_switch_started_notify(adapter->pnetdev, &chdef, 0, 0, false, 0);
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/include/osdep_service_linux.h:98,
                 from /build/source/include/osdep_service.h:54,
                 from /build/source/include/drv_types.h:27,
                 from /build/source/os_dep/linux/ioctl_cfg80211.c:17:
/nix/store/7j5krfzkiw31vkkv1jy13lpfzkiryn5s-linux-6.9-dev/lib/modules/6.9.0/source/include/net/cfg80211.h:8811:6: note: declared here
 8811 | void cfg80211_ch_switch_started_notify(struct net_device *dev,
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/os_dep/linux/ioctl_cfg80211.c:488:9: error: too many arguments to function 'cfg80211_ch_switch_notify'
  488 |         cfg80211_ch_switch_notify(adapter->pnetdev, &chdef, 0, 0);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/7j5krfzkiw31vkkv1jy13lpfzkiryn5s-linux-6.9-dev/lib/modules/6.9.0/source/include/net/cfg80211.h:8795:6: note: declared here
 8795 | void cfg80211_ch_switch_notify(struct net_device *dev,
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable 8812au and the latest kernel:
```
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.initrd.kernelModules = [
    "8812au"
  ];
```
3. Update
4. The error above should appear.

### Expected behavior
There should be no error.

### Screenshots


### Additional context
The 8812au driver we currently use https://github.com/morrownr/8812au-20210629 is no longer maintained. Should probably switch to https://github.com/morrownr/8812au-20210820.

I'm not a maintainer but could probably provide the necessary changes if switching to 20210820 is an acceptable solution.

### Notify maintainers

@moni


### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312560
