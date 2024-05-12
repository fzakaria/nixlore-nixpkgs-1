From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vesktop: don't use system vencord by default
Date: Sun, 12 May 2024 13:47:47 +0000
Message-ID: <310696.c2106253036@nixpkgs.nixlore.dev>
In-Reply-To: <310696@nixpkgs.nixlore.dev>
References: <310696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310696#issuecomment-2106253036
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure making this imperative is the right call? Using the nixpkgs vencord makes way more sense.

Please read the conversation linked in the PR description for more context — but to sum it up, Vencord in Nixpkgs suffers from inconsistent version bumps, constant breakage due to unannounced upstream changes and various other things that jeopardize the stability of using Vesktop. 

Contrariwise, the builtin updater is able to update on a per-commit basis, allowing it to match Discord upstream better and more in-time, as well as ignoring Ven's... frankly haphazard release schedule (or lack thereof). 

Using the updater is just an overall better option, unless we start to update Vencord on a per-commit basis too, which IMO would just cause unnecessary maintenance burden for the maintainers of Vencord (which I am not a part of) due to the sheer volume of commits every day — Nightly Vencord, in all honesty, is just a bit too much to bear.
