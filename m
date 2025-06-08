From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SDL2_classic{,_ttf,_image,_mixer}: drop
Date: Sun, 08 Jun 2025 08:06:55 +0000
Message-ID: <409013.c2953715669@nixpkgs.nixlore.dev>
In-Reply-To: <409013@nixpkgs.nixlore.dev>
References: <409013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409013#issuecomment-2953715669
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can't put a warning in aliases.nix for SDL2_classic and then have SDL2_classic_mixer depend on SDL2_classic, as eval will fail.
```
knownVulnerabilities = ["unmaintained-upstream"];
maintainers = [];
```
should work fine, no? And then it's hard to miss. 

> old versions of nixpkgs

It does create a dependency square (you can only compare SDL2's with older other deps) in the sense that if something breaks now, you need to rebuild it twice not once. True that older other deps are fine for everything depending on actual SDL2, of course.

I guess I will just have to port SDL2_classic forward inside my configuration, as I sometimes have to do when Nixpkgs dropping gets too eager.

> I don't think it is entirely fair to use an issue that was opened by a person that enabled and approved this very PR to then claim the PR was a bad idea.

What is unfair about «Aren't you underweighting implications of the facts you already agree with?» 

> Arguably, less buggy than legacy SDL.

Not in the practical sense: legacy SDL2 is what the games have been tested against, so avoiding its bugs' triggers is a common practice; new bugs are new and couldn't be predicted before SDL3 existed.

> At least those issues are actively being fixed!!

How the choice between «maintained» and «currently working» is «obviously the former»? «Currently working» is nice too.
