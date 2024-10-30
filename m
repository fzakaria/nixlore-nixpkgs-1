From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR+SteamVR broken on latest unstable
Date: Wed, 30 Oct 2024 12:47:15 +0000
Message-ID: <352304.c2447034645@nixpkgs.nixlore.dev>
In-Reply-To: <352304@nixpkgs.nixlore.dev>
References: <352304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352304#issuecomment-2447034645
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you confirm that it works on the commit before #341219 and is broken after?
> 
> This should work: [273673e](https://github.com/NixOS/nixpkgs/commit/273673e839189c26130d48993d849a84199523e6) This should break: [a3ccb7f](https://github.com/NixOS/nixpkgs/commit/a3ccb7f562a93826ad0112adf20dc7f697b7713e)

No. As I mentioned on the above comment, it is broken on a3ccb7f but also broken on 273673e. It works fine on fb4afaa, which on nixos-unstable commit history is immediately before the decimate pr commits, but while fb4afaa was merged after 273673e into nixos-unstable, fb4afaa’s parents are older than 273673e ones. Due to that I assume that the ALVR breaking culprit is not actually the decimate PR, but some commit between 273673e’s parent and fb4afaa’s parent commit.

As I mentioned on my above comment:


> while [fb4afaa](https://github.com/NixOS/nixpkgs/commit/fb4afaa052082fe0d9f5a325047deb429e782bdf) does [work](https://github.com/LuNeder/nixos-config/commit/3d348fd70436164de29911bd2e69436e565d1821#diff-206b9ce276ab5971a2489d75eb1b12999d4bf3843b7988cbe8d687cfde61dea0), it does not seem to be the parent commit of #341219 (git is weird). If I get the parent of [the first commit](https://github.com/NixOS/nixpkgs/commit/7014f869474850e8e8a43db61aa8566215f9a1a6) in that PR (which is [273673e](https://github.com/NixOS/nixpkgs/commit/273673e839189c26130d48993d849a84199523e6) according to github, it seems to have been merged into unstable before [fb4afaa](https://github.com/NixOS/nixpkgs/commit/fb4afaa052082fe0d9f5a325047deb429e782bdf) - but its parents are way more recent than [fb4afaa](https://github.com/NixOS/nixpkgs/commit/fb4afaa052082fe0d9f5a325047deb429e782bdf)), SteamVR is already broken there so it feels weird for the decimate pr to be the cause. If my observations are correct, I imagine that the culprit for the breakage should be somewhere between [273673e](https://github.com/NixOS/nixpkgs/commit/273673e839189c26130d48993d849a84199523e6)’s parent and [fb4afaa](https://github.com/NixOS/nixpkgs/commit/fb4afaa052082fe0d9f5a325047deb429e782bdf)’s parent commits (but I have no idea how to check those commits if github history page isn’t reliable enough for that).
