From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: handle `*Phases` variables `__structuredAttrs`-agnostically
Date: Sat, 07 Sep 2024 00:19:24 +0000
Message-ID: <339117.c2334961783@nixpkgs.nixlore.dev>
In-Reply-To: <339117@nixpkgs.nixlore.dev>
References: <339117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339117#issuecomment-2334961783
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One two things in here look scary at all to me.
>
> I did a "quick" staging build on those two and everything came up roses. 🌹🌹🦌🌹🌹
>
> Result of `nixpkgs-review pr 339117 -p python3Packages.pytest-forked -p python3Packages.pytest-xdist` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
>
>   4 packages built:
>
>
- python3Packages.pytest-forked
>
- python3Packages.pytest-forked.dist (python3Packages.pytest-forked.dist.dist)
>
- python3Packages.pytest-xdist
>
- python3Packages.pytest-xdist.dist (python3Packages.pytest-xdist.dist.dist)
>
>

It would be great if they could be handled more gracefully (e.g. without string substitutions or if-blocks). Still, I wonder if it worths it to craft a generic global Bash helper function (like `appendToVar`) for such a specific use case.
