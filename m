From: "NeuralModder" <NeuralModder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XPath shebang issue
Date: Wed, 17 Dec 2025 06:40:38 +0000
Message-ID: <281094.c3663886090@nixpkgs.nixlore.dev>
In-Reply-To: <281094@nixpkgs.nixlore.dev>
References: <281094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281094#issuecomment-3663886090
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In February 2018, a similar issue was reported in #35353 for Darwin, where the shebang character limit is 511 and shebangs exceeding that limit are completely ignored. The fix was implemented in #66446, but activated on a per-package basis (which of course results in whack-a-mole problems, see e.g. #212080), and only ever for MacOS. Somehow it doesn't appear to have occurred to anyone that this may also be an issue on Linux, where the shebang character limit is 127; although, Linux just truncates shebangs exceeding the limit so it's less immediately noticeable. Still, this issue has been present for 20 years. Are perl packages so niche that an issue like this went unnoticed that long? Had perl been starved for maintenance? It seems like it'd be a rather glaring issue, and it affects every perl application that doesn't use the PERL5LIB environment variable for dependency resolution (which has its own issues, see #263396), at least in theory. Perhaps perl programs have been able to locate dependencies impurely for many people, or something. It does seem that smaller programs tend to work without dependencies declared properly, somehow.

Anyways, thankfully, the fix has been merged into staging with #349743; all that was needed was implementing an equivalent of the fix added in #66446 in the generic perl builder, which makes for simpler code too. Now we just need to wait until that gets merged into staging-next and then master.

----------------------------------------------------
@Djabx 

> I would prefere that the xpath derivation build one wolder with all "dependencies" and we have "only" on directory in the shebang

Wouldn't work. Still too long.

> BTW why are we using the coreutils env when we could use perl directly ?
What is the point here ?

It shouldn't be doing that. If it (still) does that, that's a bug, though I suspect this has been fixed in the nearing 2 years since this issue was made.
