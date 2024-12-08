From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 4.0.0-unstable-2024-12-06
Date: Sun, 08 Dec 2024 09:37:38 +0000
Message-ID: <362352.c2525559892@nixpkgs.nixlore.dev>
In-Reply-To: <362352@nixpkgs.nixlore.dev>
References: <362352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362352#issuecomment-2525559892
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weird, I have entirely different error
> What's your hardware? Mine: CPU AMD Ryzen 7 5800X, NVIDIA GeForce RTX 3070 (drivers 565.77), Kernel 6.12.1-zen1
> 
> (looks like my error is related to nvidia gpu only)

AMD Ryzen 9 5900HX, iGPU only, kernel 6.12.1.

> Yes, there is no tag for 4.0.0, but this is what upstream chooses for (e.g.) official nightly [snaps](https://snapcraft.io/vlc).

Strictly speaking they use 4.0.0-dev, but it probably doesn't matter that much anyway.

> I also decided to compare build logs (precisely `./configure` logs) between [Ubuntu 24.04 git20241129](https://launchpadlibrarian.net/761052372/buildlog_ubuntu-noble-amd64.vlc_4.0.0~rc1~~git20241129+r104884+388~ubuntu24.04.1_BUILDING.txt.gz) logs and this build and [found](https://github.com/NixOS/nixpkgs/compare/716640a1c7c26aa0fbd84ae6c3d9afe6bfab6c0b..0e3d0ee72866ad8308c0a913997eb5e0bfd49f53) some libraries that we miss (though it didn't help for me). I am unsure if VLC really needs those libraries, but it increased derivation size by 0.5gb

Oddly enough, with your latest version VLC no longer crashes trying to play videos on my machine, so at least some of them seem to be needed in some way. Thank you!
