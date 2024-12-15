From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] [24.11] Backport gnome updates/fixes
Date: Sun, 15 Dec 2024 17:53:17 +0000
Message-ID: <365374.c2543978678@nixpkgs.nixlore.dev>
In-Reply-To: <365374@nixpkgs.nixlore.dev>
References: <365374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365374#issuecomment-2543978678
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think any of the GNOME packagers use stable so you are on your own testing the changes :-)

Oh :-(

(There are many regressions in NixOS 24.11; this is just a step towards fixing one issue: gnome remote desktop.)

> For commits authored or fixed-up by me: Cinnamon polkit_gnome removal https://github.com/NixOS/nixpkgs/commit/f1452499890d91110682c2c27f9ca62fa276f0e4 depends on a major [Cinnamon bump](https://github.com/linuxmint/cinnamon/commit/9945a8aca1550a19d377cdcb19f8addab994260e), gedit (and libgedit-* friends) bump https://github.com/NixOS/nixpkgs/commit/70e1c8e072101d2884c757d23229260838fc686d https://github.com/NixOS/nixpkgs/commit/8c2c0a4bd153c2aaafa0668312122e534160c31e https://github.com/NixOS/nixpkgs/commit/6a62c7431f2212f72049097b2ed79b93d81433bf contains both [API breaks](https://gitlab.gnome.org/World/gedit/libgedit-tepl/-/commit/9849d2dc59863592b7395303262058c75f5e9151) and [feature removals](https://gitlab.gnome.org/World/gedit/gedit/-/blame/9be74ebbc21692a0dc5fd2c0c5a1d15ceeb2e457/NEWS#L7), the gnome-circle team commit https://github.com/NixOS/nixpkgs/commit/6ae9f7472ae8997c642e9ce0b9d87efd551afc80 breaks [ofborg-eval-lib-tests](https://gist.github.com/GrahamcOfBorg/967ae795a807223c675824e895b2d988).

Thanks! I dropped them all.

> Also [162f433](https://github.com/NixOS/nixpkgs/commit/162f4339ef33f8b1bec9de8e652c455e81e3f4d1) depends on [8fe8755](https://github.com/NixOS/nixpkgs/commit/8fe87559a9040cba66cbacfc60f6f1b1fc84cf1c).

The dependent commit had a conflict, so I backed out (dropped  [162f433](https://github.com/NixOS/nixpkgs/commit/162f4339ef33f8b1bec9de8e652c455e81e3f4d1)).
