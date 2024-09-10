From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: drop gnome2.GConf dependency
Date: Tue, 10 Sep 2024 00:11:07 +0000
Message-ID: <340633.c2339366009@nixpkgs.nixlore.dev>
In-Reply-To: <340633@nixpkgs.nixlore.dev>
References: <340633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340633#issuecomment-2339366009
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the only options I had were either to force enable Steam's Linux runtime in the individual game's settings
> 
> That's the plan.

Okay, that would make sense, except wasn't the point of #8299 to disable Steam's runtime and use native dependencies? Am I misunderstanding? Was that never the intention? Or was that how Steam was handled in the past, but isn't any more? That pr _is_ almost a decade old; I wouldn't be surprised.

> The equivalent is that your game only runs on Windows Vista. Way to old for the tastes of NixOS and we want to drop gnome2 packages since years.

> So it was added to Steam because Steam itself required it which is no longer the case [a3ef4b9](https://github.com/NixOS/nixpkgs/commit/a3ef4b930e3220bf82cd2881a4b95d108f814143)
> 
> So we cannot know which games might need it. The truth is probably more than 0 but in reality we cannot know.

If the idea is to ensure that Steam works correctly, and that games are only expected to work with Steam's runtime, then removing GConf does make sense, since Steam apparently no longer needs it.

And the same probably applies to curl with gnutls (#340710), though performance may have been a reason for switching (unfortunately the reason wasn't left in the code or commit message; I'll take this as a lesson to be much more generous with comments/explanations of reasoning for code changes).
