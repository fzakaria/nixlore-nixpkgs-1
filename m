From: "jslay88" <jslay88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium applications have EGL errors and graphical glitches when using Ozone Wayland
Date: Mon, 17 Feb 2025 23:28:59 +0000
Message-ID: <334175.c2664224914@nixpkgs.nixlore.dev>
In-Reply-To: <334175@nixpkgs.nixlore.dev>
References: <334175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334175#issuecomment-2664224914
X-GitHub-Login: jslay88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A note to your solution: You simply disable the wayland protocol for chrome based apps so they run on xwayland now. Not a real solution, if you work on a wayland platform and want maximum compatibilits/integreation. E.g. when I disable native wayland on brave, resizing brave shows artifacts. Also (can be unrelated) using CTRL + MouseWheel on brave, CTRL gets stuck until I reboot for _all_ apps: I simply cannot scroll anymore in brave, even when let go from CTRL. Further more, scrolling normally on a site, it seems to skip many scrolls (scrolling is way faster now)

yes, this is true.

If i force wayland on chromium, I get the same result with hardware acceleration failing. I supposed we should probably move this issue over to chromium and not leave it here in nix. 

Other issues I have seen when gpu acceleration is failing, when using new tab on browser open (no session restore), the first tab usually will fail to render any pages beyond the new tab page. 

![Image](https://github.com/user-attachments/assets/203cd588-93db-4fb8-a734-c02e80c74064)
