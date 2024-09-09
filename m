From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: drop gnome2.GConf dependency
Date: Mon, 09 Sep 2024 22:34:21 +0000
Message-ID: <340633.c2339269468@nixpkgs.nixlore.dev>
In-Reply-To: <340633@nixpkgs.nixlore.dev>
References: <340633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340633#issuecomment-2339269468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the only options I had were either to force enable steam's Linux runtime in the individual game's settings

That's the plan. Otherwise we fight an downhill battle against slow updating linux distros.
Then the problem is hopefully in many cases with the steam linux runtime and not the packages inside nixpkgs.

> One potential solution (in addition to better documentation) would be to create a nixos option where a list of game names may be specified from a set where each entry maps to that game's required dependencies.

That's a good fit for an out of tree module. We don't want to collect potential endless lists of libraries for proprietary games you cannot easily verify yourself.
Also it would be kinda annoying to test any new games as you would need to rebuild your system with only that package to make sure nothing common is missing.

> Deprecated libraries may still be required by something; "deprecated" is in no way equivalent to "unused".

The equivalent is that you're game only runs on Windows Vista. Way to old for the tastes of NixOS and we want to drop gnome2 packages since years.

> This is why it would be best to know why exactly GConf was added in the first place; we would be able to test whether what required it still does at all (whether some game or steam itself), and if it is still required, whether the dependant is important enough. 

Before I take a look at the git blame, I bet 5 I-was-right-coins that we cannot easily figure that out.

Funny: why do we use curl with gnutls https://github.com/nixos/nixpkgs/commit/7dff2c53d4c346df8febf2006c6143097b473236 🤷🏼 

So it was added to steam because steam itself required it which is no longer the case https://github.com/NixOS/nixpkgs/commit/a3ef4b930e3220bf82cd2881a4b95d108f814143

So we cannot know which games might need it. The truth is probably more than 0 but in reality we cannot know.
