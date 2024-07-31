From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should "unused code" that are "useful" in a file be removed (or commented out)?
Date: Wed, 31 Jul 2024 03:37:00 +0000
Message-ID: <331085.c2259575507@nixpkgs.nixlore.dev>
In-Reply-To: <331085@nixpkgs.nixlore.dev>
References: <331085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331085#issuecomment-2259575507
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the fix here I guess is:

1. Don't report unused `with` when suffixed by a empty list `[ ]` of set `{ }`, as they are obvious and are less likely to cause a problem, and if they cause a problem after some edits, we can still catch that in other checks such as escaping `with`.
2. Don't report unused argument when using together with `@args` pattern, but do report unused argument if they have a default value in this case (the default value won't take effect, as noted above)
3. Adding ignoring flags, this needs refactoring the parser so may need to wait a bit longer

I would like to remind everyone that inclyc is currently unable to escape due to some serious matters, so there may not be any progress this week or next week. At present, CI is still working relatively well and can detect more than 10 incorrect writings a day, so the status quo should be maintained for the time being. For the few PRs that have errors due to 2 and 3, if there is nothing inappropriate, please remind them to ignore the errors first.
