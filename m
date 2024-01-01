From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix waylandSupported=false to actually disable wayland
Date: Mon, 01 Jan 2024 18:13:57 +0000
Message-ID: <277807.c1873425281@nixpkgs.nixlore.dev>
In-Reply-To: <277807@nixpkgs.nixlore.dev>
References: <277807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277807#issuecomment-1873425281
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From a user's perspective: there's a `nixos` module called `services.calibre-server`, which would be nice to run on a headless _server_.

Then it is the responsibility of the `calibre-server` package. If we do not like that it depends on a “headful” dependency, the solution should be removing it completely, not trying  to whittle it down to a useless state.

We can, of course, discuss compromises when the proper solution (i.e. full removal) turns out to be not feasible, but it cannot come before the infeasibility has been demonstrated.

> And this PR only fixes the functionality that's already intended in the derivation

https://github.com/NixOS/nixpkgs/commit/d756aee6f6f38fac8980627f670b8ffadb20fe53 was introduced in time Wayland support was still relatively new (it was actually broken for two months without anyone noticing because https://github.com/NixOS/nixpkgs/commit/325cfb219280bb9f6a5be39290750775572156fd forgot to add wayland-protocols dependency) so I would not take it being part of the arguments for “intents of the derivation”. We typically only keep feature arguments for dependencies that are big or otherwise problematic and this might have just slipped our attention.

I just do not see disabling Wayland support as something desirable, especially when the removal of X11 support from leaf packages might actually become a reality in 2024.
