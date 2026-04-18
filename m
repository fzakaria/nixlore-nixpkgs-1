From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `pkgs.lua` resolve to lua 5.2.4 instead of a more modern version
Date: Sat, 18 Apr 2026 12:57:20 +0000
Message-ID: <323083.c4273703894@nixpkgs.nixlore.dev>
In-Reply-To: <323083@nixpkgs.nixlore.dev>
References: <323083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323083#issuecomment-4273703894
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> lua is not like other languages, they make breaking changes even on "minor" versions. 5.2 and 5.3 are practically different languages

That's why. lua is popular in embedded where once you set on a version, you dont upgrade. This can be seen in the amybe more brittle package manager than in other languages, people would just bundle the dependencies.
For instance neovim uses 5.1 with no plan to upgrade, also because luajit only supports 5.1 and is a super fast interpreter.

> Hmm, that would be an argument against having a lua alias pointing to the latest at all.

Makes sense. Not strong enough to remove the current alias IMO as it is practical as well if you just dabble with it. 

> Another consideration is that some rocks in nixpkgs are so out of date that they won't work with recent Lua. 
> ...
> There are several broken packages: https://github.com/NixOS/nixpkgs/pull/399219#issuecomment-2809953708

This needs to be nuanced with the previous points. Right now we mark as broken packages for interpreters that are not supported by the author but it's not actually "broken". Now that we have meta.problems, we could probably show a better explanation message.

>  It seems there is not a sufficient process for updating.

The updater is more robust than ever and there are regular updates these days, mostly by @khaneliman , mostly driven by neovim dependencies that target 5.1 for instance.

While I would have preferred the `lua` alias to target lua5.1 as it the most popular version of lua in nixpkgs I beleive, now that it has been updated to 5.2, we might as well target 5.4 (5.5 is too recent, too few packages support it).

I have no motivation/time to do it but can review/merge the change. Process would be:
- update alias
- run a nixpkgs-review
- compare "broken" packages against master
- fix what is relevant
- profit
