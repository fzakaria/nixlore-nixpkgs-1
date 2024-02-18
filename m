From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Sun, 18 Feb 2024 15:03:25 +0000
Message-ID: <288841.c1951351747@nixpkgs.nixlore.dev>
In-Reply-To: <288841@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#issuecomment-1951351747
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized something really important, for which I feel pretty silly:

There is already a tool called [`dub2nix`](https://github.com/lionello/dub2nix) outside of the Nixpkgs tree.

I missed it because I called this one `dub-to-nix` (based on `nuget-to-nix`, which it turns out is the only one to use `-to-nix` instead of `2nix`).

So, it turns out I've been doing a quite bit of duplicate work.
But I think it can be very useful if 2 people try to solve the same problem separately, and then compare their solutions.

So, @lionello I'd appreciate some feedback about my current work and how this should move forward, in your opinion.

My solution currently:
- had less time spent on it
- is more lightweight (only a script)
- doesn't support multiple registries
- doesn't do testing (but that could be added easily)
- fails due to special characters inside zip files when prefetching

AFAICT your solution has lots of IFDs, which won't get accepted in nixpkgs.
