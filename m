From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuild policy for tiny packages is unclear
Date: Sun, 21 Jul 2024 10:01:37 +0000
Message-ID: <288515.c2241551304@nixpkgs.nixlore.dev>
In-Reply-To: <288515@nixpkgs.nixlore.dev>
References: <288515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288515#issuecomment-2241551304
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I forgot that the 1-2 builds/second was for all 4 platforms combined. We're talking 24k jobs then, not 6k, and that'd be 6h at 1 build/s.

I did a little test last night where I used my local hackspace's 4 Nix builders to do remote builds similar to what hydra would do. The remote builders aren't the fastest machines (about as fast as a typical mid-range desktop CPU these days) and likely had something else going on at the time too but that shouldn't be too unrealistic. I ran with `-j 0` so that the machine itself doesn't do any local builds, only remote.

One more thing I should mention is that I was limited to just 14 parallel builds across all of them which is likely a big factor in this. I don't know how that looks for a hydra eval but, IIRC from a discussion on load factor, parallelism is quite high there.

It took about 2.5-3h to build all 6k emacsPackages. I'm a little unclear since it aborted a couple times due to "too many open files" which I remedied by running the build process as root but it's at least 130m, likely closer to 180min. That's <1 build/s in any case.

A saving grace here could be that this is just one platform and the build of each platform could conceivably be ran in parallel but I don't know whether hydra/nix remote build can do that.
