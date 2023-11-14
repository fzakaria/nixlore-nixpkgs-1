From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtx: unvendor hamlib
Date: Tue, 14 Nov 2023 23:22:35 +0000
Message-ID: <266355.c1811549518@nixpkgs.nixlore.dev>
In-Reply-To: <266355@nixpkgs.nixlore.dev>
References: <266355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266355#issuecomment-1811549518
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdblack98 Latest worked somewhat, just feels a little slow on TX. Starts maybe 2-2.5s into the 15s cycle. I'll capture a wsjtx debug shortly and follow up. 

Something interesting is the split frequency tries to set with an offset 1000hz like normal, but then on switch changes back to center. Then sticks to the 1000hz offset. Not sure if that's 100% working as expected. For example on 2m where I'm testing it usually shows, 144.174 / 144.175 when working in the top half of the sideband. 144.174 / 144.173 when working in the lower half of the sideband. 

Perhaps part of this is the 2s delay.

It feels like it's trying to fake it while using split. Change the current VFO frequency as well as changing VFO.

Pulled at this commit https://github.com/Hamlib/Hamlib/commit/d868f1a545a753f1b8b1c47b30ae0383b3ff4483
```
  src = fetchgit {
    url = "https://github.com/${pname}/${pname}.git";
    rev = "d868f1a545a753f1b8b1c47b30ae0383b3ff4483";
    sha256 = "sha256-rce0pQ1M8loLtkaD7SGOLjIo2ZhUuTk2Y9K2+AI1XR8=";
  };
```
