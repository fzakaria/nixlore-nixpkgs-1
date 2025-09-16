From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Tue, 16 Sep 2025 15:22:07 +0000
Message-ID: <398587.c3299267646@nixpkgs.nixlore.dev>
In-Reply-To: <398587@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#issuecomment-3299267646
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm [running](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/17770479617) another nixpkgs-review, because the rebuild count is currently _linux 384, darwin 2_, however [the last run](https://github.com/NixOS/nixpkgs/pull/398587#issuecomment-3285973931) only built 4 tests and 2 packages. That's because it was run using `-p`, which is useful for specifying tests, but causes nixpkgs-review to ignore the eval comparison diff meaning reverse dependencies don't get built.

Even when rebasing this PR on `nixos-unstable`, I'm [struggling](https://github.com/MattSturgeon/nix-config/actions/runs/17768924503/job/50499548361?pr=87#step:6:10423) to get my config to build. This is because of issues with `xdg-desktop-portal`, which is one of the packages indirectly changed by this PR.

Details

https://github.com/MattSturgeon/nix-config/actions/runs/17768924503/job/50499548385?pr=87#step:6:8078
```
error: Cannot build '/nix/store/my62q9r05sd4a5kkxz40xdzgbjapb5s4-xdg-desktop-portal-1.20.3.drv':

(/build/source/build/src/xdg-desktop-portal:4075):
  xdg-desktop-portal-WARNING **: 14:31:19.149:
  Sound validation: Rejecting sound because validator failed:
  Child process exited with code 1

=========================== short test summary info ============================
FAILED ../tests/test_notification.py::TestNotification::test_sound_fd - gi.re...
======================== 1 failed, 18 passed in 31.53s =========================

Summary of Failures:

10/27 xdg-desktop-portal:integration / integration/dynamiclauncher  FAIL            6.67s   exit status 1
19/27 xdg-desktop-portal:integration / integration/notification     FAIL           33.06s   exit status 1
```
So, I _suspect_ removing `-Dfirewalld_zone=false` is somehow negatively affecting some reverse dependencies of networkmanager. Although, based on the [previous discussion](https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347319003) it should have minimal impact on its dependents.
