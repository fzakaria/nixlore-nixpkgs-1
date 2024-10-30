From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR+SteamVR broken on latest unstable
Date: Wed, 30 Oct 2024 11:25:12 +0000
Message-ID: <352304.c2446705474@nixpkgs.nixlore.dev>
In-Reply-To: <352304@nixpkgs.nixlore.dev>
References: <352304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352304#issuecomment-2446705474
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there is a fix here #351928 (this cannot be cherry picked, there are more things in staging-next that is required for this to work according to k900). Running that PR has worked for me without any issues.
> 
> It is also possible to run revision [fb4afaa](https://github.com/NixOS/nixpkgs/commit/fb4afaa052082fe0d9f5a325047deb429e782bdf) before the decimate of Steam.
> 
> There is also another PR trying to "un-decimate" Steam here #352004 .
> 
> This issue can be closed once either #351928 or #352004 has been merged into unstable latest, and confirmed to be working in there.


Hey! Can you confirm that it actually still works for you on #352004 or #351928 on their latest commits/force-pushes? Switching my system to those don’t fix SteamVR/ALVR at all for me!
(ALVR/SteamVR continues broken on [undecimate](https://github.com/LuNeder/nixos-config/commit/6a78143a684622bc6de314bdbfd8d592662102f7#diff-206b9ce276ab5971a2489d75eb1b12999d4bf3843b7988cbe8d687cfde61dea0) and on the [new K900 PR](https://github.com/LuNeder/nixos-config/commit/b4174da1e1bfc3d0eb73d672904fa7f65e3c71ef#diff-206b9ce276ab5971a2489d75eb1b12999d4bf3843b7988cbe8d687cfde61dea0) exactly the same way as on latest unstable)

Aditionally: while [fb4afaa](https://github.com/NixOS/nixpkgs/commit/fb4afaa052082fe0d9f5a325047deb429e782bdf) does [work](https://github.com/LuNeder/nixos-config/commit/3d348fd70436164de29911bd2e69436e565d1821#diff-206b9ce276ab5971a2489d75eb1b12999d4bf3843b7988cbe8d687cfde61dea0), it does not seem to be the parent commit of #341219 (git is weird). If I get the parent of [the first commit](https://github.com/NixOS/nixpkgs/commit/7014f869474850e8e8a43db61aa8566215f9a1a6) in that PR (which is [273673e](https://github.com/NixOS/nixpkgs/commit/273673e839189c26130d48993d849a84199523e6) according to github, it seems to have been merged into unstable before fb4afaa - but its parents are way more recent than fb4afaa), SteamVR is already broken there so it feels weird for the decimate pr to be the cause. If my observations are correct, I imagine that the culprit for the breakage should be somewhere between 273673e’s parent and fb4afaa’s parent commits (but I have no idea how to check those commits if github history page isn’t reliable enough for that).
