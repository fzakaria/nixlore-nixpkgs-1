From: "jrick" <jrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: disable known flaky tests (set `TEST_IN_CI`)
Date: Sun, 14 Apr 2024 21:01:40 +0000
Message-ID: <272685.c2054183274@nixpkgs.nixlore.dev>
In-Reply-To: <272685@nixpkgs.nixlore.dev>
References: <272685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272685#issuecomment-2054183274
X-GitHub-Login: jrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing these errors with latest release-23.11 building xdg-desktop-portal 1.18.1.  Needs a backport?

```
@nix { "action": "setPhase", "phase": "checkPhase" }
Running phase: checkPhase
mesonCheckPhase flags: ''
 1/28 xdg-desktop-portal / testdb                                     OK               0.00s   3 subtests passed
 2/28 xdg-desktop-portal / test-doc-portal                            SKIP             0.00s   0 subtests passed
 3/28 xdg-desktop-portal:portals / test-portals-account               OK               1.78s   7 subtests passed
 4/28 xdg-desktop-portal:portals / test-portals-background            OK               1.06s   5 subtests passed
 5/28 xdg-desktop-portal:portals / test-portals-camera                OK               2.01s   9 subtests passed
 6/28 xdg-desktop-portal:portals / test-portals-color                 OK               1.83s   5 subtests passed
 7/28 xdg-desktop-portal:portals / test-portals-email                 ERROR            2.48s   killed by signal 6 SIGABRT
>>> XDP_UNINSTALLED=1 XDG_CURRENT_DESKTOP=test XDG_DATA_DIRS=/build/source/build/tests/share MALLOC_PERTURB_=16 G_DEBUG=gc-friendly G_TEST_SRCDIR=/build/source/tests G_TEST_BUILDDIR=/build/source/build/tests /build/source/build/tests/test-portals --verbose --keep-going --tap -p /portal/email

 8/28 xdg-desktop-portal:portals / test-portals-inhibit               ERROR            7.14s   killed by signal 6 SIGABRT
>>> XDP_UNINSTALLED=1 XDG_CURRENT_DESKTOP=test XDG_DATA_DIRS=/build/source/build/tests/share G_DEBUG=gc-friendly G_TEST_SRCDIR=/build/source/tests G_TEST_BUILDDIR=/build/source/build/tests MALLOC_PERTURB_=83 /build/source/build/tests/test-portals --verbose --keep-going --tap -p /portal/inhibit

 9/28 xdg-desktop-portal:portals / test-portals-location              OK               1.50s   1 subtests passed
10/28 xdg-desktop-portal:portals / test-portals-notification          OK               1.60s   6 subtests passed
11/28 xdg-desktop-portal:portals / test-portals-openfile              OK               2.82s   15 subtests passed
12/28 xdg-desktop-portal:portals / test-portals-openuri               OK               1.82s   8 subtests passed
13/28 xdg-desktop-portal:portals / test-portals-prepareprint          OK               1.94s   7 subtests passed
14/28 xdg-desktop-portal:portals / test-portals-print                 OK               1.82s   7 subtests passed
15/28 xdg-desktop-portal:portals / test-portals-savefile              OK               1.92s   7 subtests passed
16/28 xdg-desktop-portal:portals / test-portals-screenshot            OK               1.79s   6 subtests passed
17/28 xdg-desktop-portal:portals / test-portals-trash                 OK               1.13s   2 subtests passed
18/28 xdg-desktop-portal:portals / test-portals-wallpaper             OK               2.12s   6 subtests passed
19/28 xdg-desktop-portal:portals / limited-portals-openfile           OK               2.85s   15 subtests passed
20/28 xdg-desktop-portal:portals / limited-portals-savefile           OK               1.89s   7 subtests passed
21/28 xdg-desktop-portal / test-permission-store                      OK               0.09s   14 subtests passed
22/28 xdg-desktop-portal / test-xdp-utils                             OK               0.02s   6 subtests passed
23/28 xdg-desktop-portal:pytest / pytest test_trash                   OK               1.23s
24/28 xdg-desktop-portal:pytest / pytest test_clipboard               OK               5.59s
25/28 xdg-desktop-portal:pytest / pytest test_email                   OK               7.79s
26/28 xdg-desktop-portal:pytest / pytest test_inputcapture            OK               7.84s
27/28 xdg-desktop-portal:pytest / pytest test_remotedesktop           OK               9.11s
28/28 xdg-desktop-portal:pytest / pytest test_globalshortcuts         OK              13.80s

Ok:                 25  
Expected Fail:      0   
Fail:               2   
Unexpected Pass:    0   
Skipped:            1   
Timeout:            0   

Full log written to /build/source/build/meson-logs/testlog.txt
```
