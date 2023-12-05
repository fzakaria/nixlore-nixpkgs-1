From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 1.18.1 -> 1.18.2
Date: Tue, 05 Dec 2023 05:45:48 +0000
Message-ID: <270085.c1840053951@nixpkgs.nixlore.dev>
In-Reply-To: <270085@nixpkgs.nixlore.dev>
References: <270085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270085#issuecomment-1840053951
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, Hydra has repeatedly issues with some tests being flaky, e.g. now
```
 8/28 xdg-desktop-portal:portals / test-portals-inhibit               ERROR            2.39s   killed by signal 6 SIGABRT
>>> XDP_UNINSTALLED=1 XDG_CURRENT_DESKTOP=test XDG_DATA_DIRS=/build/source/build/tests/share G_DEBUG=gc-friendly G_TEST_SRCDIR=/build/source/tests G_TEST_BUILDDIR=/build/source/build/tests MALLOC_PERTURB_=97 /build/source/build/tests/test-portals --verbose --keep-going --tap -p /portal/inhibit

20/28 xdg-desktop-portal:portals / limited-portals-savefile           ERROR            0.93s   killed by signal 6 SIGABRT
>>> MALLOC_PERTURB_=241 XDP_UNINSTALLED=1 XDG_CURRENT_DESKTOP=limited XDG_DATA_DIRS=/build/source/build/tests/share G_DEBUG=gc-friendly G_TEST_SRCDIR=/build/source/tests G_TEST_BUILDDIR=/build/source/build/tests /build/source/build/tests/limited-portals --verbose --keep-going --tap -p /limited/savefile
```

It's a bit annoying, as it always blocks channel and moreover blocks various packages from building (and it's hard to restart them all without retrying also completely unrelated failures).
