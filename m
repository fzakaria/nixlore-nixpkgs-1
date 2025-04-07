From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.3.11.7212 -> 6.4.6.1370
Date: Mon, 07 Apr 2025 11:04:51 +0000
Message-ID: <393649.c2782940887@nixpkgs.nixlore.dev>
In-Reply-To: <393649@nixpkgs.nixlore.dev>
References: <393649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393649#issuecomment-2782940887
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ultimatelly failed to produce a usable Zoom for NixOS without FHS environment.  Well, it's probably "usable", but having the main window open causes a constant high CPU usage.  The reason appears to be that the main window needs `ZoomWebviewHost` to display the dashboard widget.  I haven't found a way to patch/wrap/whatever `ZoomWebviewHost` such that it properly serves its caller.  The main window's programs seems to constantly start or look for `ZoomWebviewHost` in a busy loop, thereby causing the high CPU usage.

Nevertheless, I have pushed a branch implementing the above solution/behaviour: https://github.com/Yarny0/nixpkgs/tree/zoom-nonfhs-high_cpu_load .  Maybe someone else is still satisfied with the CPU load and/or can take that branch up to find a better solution than I have.

I also prepared a second branch that finally moves Zoom into a `buildFHSEnv`: https://github.com/Yarny0/nixpkgs/tree/zoom-fhs .  With current Zoom version, this is the only solution I have to found to use Zoom on NixOS.  The FHS implementation might also fix https://github.com/NixOS/nixpkgs/issues/359533 (my branch contains a [commit](https://github.com/Yarny0/nixpkgs/commit/68ba6b7e2821b8a985c059fd5abf6ce141157397) to that end).  Without FHS, it seemed [not possible](https://github.com/NixOS/nixpkgs/pull/381281#issuecomment-2654701506) without [interventions at the system level](https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2752433364).

Apparently, [Zoom is considering to change their implementation to help nixpkgs use `xdg-desktop-portal`](https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2751724354).  It might be worthwhile to wait for that change before implementing any changes in the wrapper/patching code.

Notifying @philiptaron , as you really helped me when I implemented the dynamic loader tricker in https://github.com/NixOS/nixpkgs/pull/381281 and also [offered me to ping you](https://github.com/NixOS/nixpkgs/pull/381281#pullrequestreview-2618440109) on future developments.

I'm considering to open a pull request for https://github.com/Yarny0/nixpkgs/tree/zoom-fhs , but I'm not sure if

1. `buildFHSEnv` is an acceptable solution in general, as it surely has drawbacks compared to `patchelf` and friends
2. we should wait for the next Zoom version, [possibly coming in 7 days and bringing changes for `xdg-desktop-portal](https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2751724354)
3. it works at all as I haven't tested it yet (besides `passthru.tests` and just looking at the main windows)

I will work on 3, but maybe you (or someone else) has an opinion on 1 and 2.
