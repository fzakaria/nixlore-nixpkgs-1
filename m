From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Thu, 12 Dec 2024 16:11:32 +0000
Message-ID: <357053.c2539394900@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#issuecomment-2539394900
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The Nix deprecation story is messy enough as it is

I don't think this is strictly related to the Nix deprecation story: minver is supposed to be bumped conservatively to give even older instances a chance to upgrade.

The 2.3 thing just became a very hot topic since 2.4+ are somewhat controversial (tl;dr flakes and a very large diff) which is why I'm a little hesitant to write it off (also, it's still maintained).

I fully agree with what @wolfgangwalther said here, we should stop supporting Nix versions to get rid of workarounds like that (I mean, there are a bunch of places that don't check for both cases, so technically 2.3 is broken there currently) and I think this is the quicker way to achieve that. Also, I think Tvix is targeting Nix 2.3 as baseline?

Anyways, at the end of the day, somebody has to make that call. I think we even had a Nixpkgs architecture team in the past ;-)

> We could also consider somehow making the distinction between "version needed for eval" and "version needed for building"

I get the motivation, but wouldn't it be awkward if your Nix is sufficient to evaluate, but not to build nixpkgs?

Anyways, @wolfgangwalther the current state looks reasonable. I'd go through the changes soonish one last time and merge then.
