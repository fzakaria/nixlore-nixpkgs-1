From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pythonRelaxDepsHook: add pythonRelaxDepsUpperOnly
Date: Mon, 09 Sep 2024 21:41:07 +0000
Message-ID: <340649.c2339204314@nixpkgs.nixlore.dev>
In-Reply-To: <340649@nixpkgs.nixlore.dev>
References: <340649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340649#issuecomment-2339204314
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like to believe that the upstream version contraints are not entirely a source of noise, and lower bounds age well while upper bounds do not. The upper bounds are also often just noise due to poetry being overly pessimistic and by default adding upper constraints to the next minor version.

If upstream bumps the lower bound of a dep past the version we have packaged, I believe we should have the opportunity to catch that in the form of a build failure and inspect the situation. These cases are usually quite simple to fix: bump that dep rather than relax the lower version bound.

Also a few questions:

1. Would it make sense to change `pythonRelaxDepsUpperOnly` into `pythonRelaxDepsUpperBound` and have it accept a list of packages like the other attributes, rather than being a boolean only?
2. If this proves gainful, would you be on board to make it the default relax mode? (a lengthy process, like `--replace-fail`)
3. Should we add a `.lower()` when matching `requirement.name`? Case sensitivity is the most common issue I see when people try to use this hook.
