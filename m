From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.trivial: rename NIX_ABORT_ON_WARN to NIXPKGS_ABORT_ON_WARN
Date: Mon, 22 Apr 2024 21:23:31 +0000
Message-ID: <306026.c2070976472@nixpkgs.nixlore.dev>
In-Reply-To: <306026@nixpkgs.nixlore.dev>
References: <306026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306026#issuecomment-2070976472
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth 

> So my preferred way forward is to still build this into Nix

This would, of course, be the cleaner way to do it, and I'd much prefer it over the current situation. However, the current state has now existed for ~two and a half years, and unless I've overlooked something (admittedly possible, github search being what it is) there have been no plans to actually change it on the nix side after it was not done during or after adding `builtins.traceVerbose`.

> but it would be messier, as users first have to learn to use NIXPKGS_ABORT_ON_WARN, and then switch back to NIX_ABORT_ON_WARN or --abort-on-warn. If we leave Nixpkgs as is, there's no need to learn anything.

yes there is: the need to learn that this variable behaves differently then expected, and that it does not work in pure evaluation mode (which recently cost me some time during and after https://github.com/NixOS/nixpkgs/pull/303841 while looking at how the module options documentation is built, and how to check that it does, indeed, still work — and I expect others will have run into similarly confusing corners when dealing with it).

So while I can see the motivation for waiting further, to reduce possible future confusion later on (in case this gets merged & then nix does add a similar feature), I'm a little skeptical of doing so if this means keeping a *current* source of confusion around for (potentially) an undefined future period of time.
