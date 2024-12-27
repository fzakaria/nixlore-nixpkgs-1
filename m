From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xf86-video-nouveau: unpin and update to fix missing function
Date: Fri, 27 Dec 2024 04:31:02 +0000
Message-ID: <368476.c2563302879@nixpkgs.nixlore.dev>
In-Reply-To: <368476@nixpkgs.nixlore.dev>
References: <368476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368476#issuecomment-2563302879
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes this build failure:
```
Running phase: buildPhase
build flags: -j80 SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
make  all-recursive
make[1]: Entering directory '/build/xf86-video-nouveau-3ee7cbca8f9144a3bb5be7f71ce70558f548d268'
Making all in src
make[2]: Entering directory '/build/xf86-video-nouveau-3ee7cbca8f9144a3bb5be7f71ce70558f548d268/src'
  CC       nouveau_copy.lo
  CC       nouveau_copy90b5.lo
  CC       nouveau_copya0b5.lo
  CC       nouveau_copy85b5.lo
  CC       nouveau_xv.lo
  CC       nouveau_exa.lo
  CC       nouveau_dri2.lo
  CC       nouveau_sync.lo
  CC       nouveau_present.lo
  CC       nv_accel_common.lo
  CC       nouveau_wfb.lo
  CC       nv_driver.lo
  CC       nv_shadow.lo
  CC       nv04_exa.lo
  CC       nv04_xv_ovl.lo
  CC       nv04_xv_blit.lo
  CC       nv10_exa.lo
  CC       nv10_xv_ovl.lo
  CC       nv30_exa.lo
  CC       nv30_xv_tex.lo
  CC       nv40_exa.lo
  CC       nv40_xv_tex.lo
  CC       nv50_accel.lo
  CC       nv50_xv.lo
  CC       nv50_exa.lo
  CC       nvc0_accel.lo
  CC       nvc0_exa.lo
  CC       nvc0_xv.lo
  CC       vl_hwmc.lo
  CC       drmmode_display.lo
nv_driver.c: In function 'NVScreenInit':
nv_driver.c:1451:23: error: implicit declaration of function 'wfbScreenInit'; did you mean 'fbScreenInit'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Wa>
 1451 |                 ret = wfbScreenInit(pScreen, FBStart, pScrn->virtualX,
      |                       ^~~~~~~~~~~~~
      |                       fbScreenInit
make[2]: *** [Makefile:674: nv_driver.lo] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/build/xf86-video-nouveau-3ee7cbca8f9144a3bb5be7f71ce70558f548d268/src'
make[1]: *** [Makefile:455: all-recursive] Error 1
make[1]: Leaving directory '/build/xf86-video-nouveau-3ee7cbca8f9144a3bb5be7f71ce70558f548d268'
make: *** [Makefile:387: all] Error 2
```
