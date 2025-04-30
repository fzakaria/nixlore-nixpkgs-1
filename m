From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: fix platform-based condition
Date: Wed, 30 Apr 2025 22:33:47 +0000
Message-ID: <403106.c2843533467@nixpkgs.nixlore.dev>
In-Reply-To: <403106@nixpkgs.nixlore.dev>
References: <403106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403106#issuecomment-2843533467
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We can't use `availableOn hostPlatform rocmPackages.clr` because
> > `rocmPackages.clr` as a whole supports additional platforms.
> 
> This part of the commit message doesn't make sense to me. Can you fix up that sentence?

I'm trying to say `availableOn hostPlatform rocmPackages.clr` would be true for any platform listed in `rocmPackages.clr.meta.platforms`, which is a superset of the packages that rocm-clang is known to work on. Therefore it isn't restrictive enough for this case.

Do you have a suggestion for alternative wording?
