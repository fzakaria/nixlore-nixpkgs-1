From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigpemu: 1.17 -> 1.18, fix metadata
Date: Fri, 07 Feb 2025 22:46:41 +0000
Message-ID: <373863.c2644267629@nixpkgs.nixlore.dev>
In-Reply-To: <373863@nixpkgs.nixlore.dev>
References: <373863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373863#issuecomment-2644267629
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're back to running 1.17 but that doesn't make a difference in this case.

I normalised the traces as best I could and the two things that jump out at me are:
* I have wayland related libraries, and you don't. I don't think wayland is a requirement but if you have an easy way to try under `sway` or similar that might rule it out.
* I load `libEGL.so` and you load other related libraries but not that one.

If you're patient enough to try one more time we can try the inverse (`-Z` not `-z`) which will show failed `openat` calls.

`strace -fZe openat bigpemu 2>&1 | grep --line-buffered '\.so'  | nc termbin.com 9999`
https://termbin.com/yav6
