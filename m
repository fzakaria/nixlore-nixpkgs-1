From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Test the perf impact of inheriting from lib
Date: Sun, 12 Nov 2023 18:24:32 +0000
Message-ID: <266886.c1807203337@nixpkgs.nixlore.dev>
In-Reply-To: <266886@nixpkgs.nixlore.dev>
References: <266886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266886#issuecomment-1807203337
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not hard to add an 8-bit counter indicating how many times a code block has been entered.

Indeed that' does not seem to the hard part, but then that's not a sufficient solution for exactly equal performance as you suggest. For that you'd have to magically switch out the `Expr` in the relevant thunks (not tractable), or accept that only new thunks have improved performance, or accept a conditional in `Env`'s value retrieving logic.
I haven't tried this or thought too long about it so I might have overlooked something. That'd be great.
