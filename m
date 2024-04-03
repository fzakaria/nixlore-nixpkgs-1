From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Wed, 03 Apr 2024 12:50:24 +0000
Message-ID: <300055.c2034520147@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2034520147
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgrading to 5.4.6 is a start, but--I would argue--not enough. See https://joeyh.name/blog/entry/reflections_on_distrusting_xz/ for significantly more verbose reasoning.

Debian decided to roll back to before Jian Tan had touched the code at all. There are a great number of highly invasive commits there, which will take months to sort through; some may very well add safety issues, and some of those safety issues may be deliberate.

Taking https://git.tukaani.org/?p=xz.git;a=commitdiff;h=de5c5e417645ad8906ef914bc059d08c1462fc29 as an example: This fine-tunes the bounds-checking for dictionary inserts (right in the first diff), which is a type of change that's highly prone to error; since it changes the contract, all call sites would need to be audited for correctness. *Not* all the call sites were switched to the _safe variant. In context, this might be adding a backdoor that could be triggered using a carefully constructed xz archive.

That *particular* commit was merged after the release of 5.4.6, so it isn't a concern for NixOS now. Unfortunately there are hundreds of others.

Rolling back to a 2 year old version isn't a great solution either, though--there are API changes, CVEs, not to mention performance would drop. One option might be to switch to https://git.joeyh.name/index.cgi/xz-unscathed/, though obviously, this assumes *that* isn't backdoored.

...but if we can't assume that most software isn't backdoored, then we might as well give up and go home.
