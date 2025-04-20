From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: make extensible
Date: Sun, 20 Apr 2025 12:34:51 +0000
Message-ID: <391695.c2817150717@nixpkgs.nixlore.dev>
In-Reply-To: <391695@nixpkgs.nixlore.dev>
References: <391695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391695#issuecomment-2817150717
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Best use case I've come across since being concious of the existence of difftastic:
```
nix shell nixpkgs#difftastic --command git -c diff.external=difft show --ext-diff
```
shows the diff for `3a6e74ef144539c0f38a2a31af62d90943725cc6` is actually fairly minimal.

In terms of code comments, I see you've introduced references to variables via `self`, but also done `with self;` - was your intent to drop the `with self;`? Seems like a good idea if so. I would rather do either-or. Either introduce all references via self, or use `with` (and fix it later), but prefer not a mix of both, unless you have a good reason.

The other obvious missing thing is examples of its use. Could you add a doc for it or something? The commit message and the PR body would also be a good places to put such a thing.
