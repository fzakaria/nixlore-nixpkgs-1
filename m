From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix waylandSupported=false to actually disable wayland
Date: Tue, 02 Jan 2024 12:04:11 +0000
Message-ID: <277807.c1873943983@nixpkgs.nixlore.dev>
In-Reply-To: <277807@nixpkgs.nixlore.dev>
References: <277807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277807#issuecomment-1873943983
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then it is the responsibility of the `calibre-server` package. If we do not like that it depends on a “headful” dependency, the solution should be removing it completely, not trying to whittle it down to a useless state.

The point I was trying to make is that there are frameworks (like `Qt`) that are not limited to "headful" usage, and I believe it would be very bad UX of `nixpkgs` to force a huge chain of unwanted dependencies on the user just because he wants to use a package that has a mandatory dependency on such a framework. By extension this means the ability to switch off features based on their dependencies is needed for such frameworks if we want to provide the user with any choice regarding "unwanted bloat".

> 
> We can, of course, discuss compromises when the proper solution (i.e. full removal) turns out to be not feasible, but it cannot come before the infeasibility has been demonstrated.

This type of thing is not possible to control in that package, because it simply depends on `Qt`, i.e. the whole chain of "unnecessary" packages is very much indirect. The point here is that *if we want to have any way of supporting things like e.g. a **headless** profile in `nixpkgs`*, we cannot do so without supporting some kind of "boolean switch arguments" in the packages that are (part of) (G)UI frameworks like `Qt` and `gtk`.

> I just do not see disabling Wayland support as something desirable, especially when the removal of X11 support from leaf packages might actually become a reality in 2024.

The intention here is by no means limited to `wayland`, but as one step on the way (even if in an as yet not-standardised form) to a consistent handling of "use profiles" throughout `nixpkgs`. The intention is meant rather as an extension of the `noXlibs` concept, which is logically slowly becoming obsolete in its current form, but which is obviously meant to support a thing like a "headless" profile consistently throughout `nixpkgs`.

To be fair, in that respect this PR doesn't make the `gtk3` derivation *much* better, so I understand your doubt, but I believe the *intent* is very much valid and the implementation is also functional and has no negative side-effects, so it's a (small) step forward, while the "removal of choice" constitutes a step backward IMO, both in intent and in effect.
