From: "chopper2000uk" <chopper2000uk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libqalculate: add wayland support with dependent gnuplot
Date: Thu, 29 May 2025 17:14:06 +0000
Message-ID: <411795.c2920048441@nixpkgs.nixlore.dev>
In-Reply-To: <411795@nixpkgs.nixlore.dev>
References: <411795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411795#issuecomment-2920048441
X-GitHub-Login: chopper2000uk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Admittedly it maybe be bit early to try and jump ship from X, and I do use `xwayland-satellite` as a stop gap.

That is a much bigger question, as far as when nix should be maybe more Wayland first focused with its packages, something I'm sure is probably a long way of. 

Admittedly relativity new to nix so probably a bit ignorant. I appreciate that `gnuplot` is a dependency of `libqalculate`, if you want to use plotting, and the nix way is to tightly couple them with absolute store paths to contain all the dependencies within its closure. But then it is an optional dependency that calls out to `gnuplot`, and it looks like the function `canPlot` checks for the existence of `gnuplot` within search paths at runtime. Obviously the implication on removing that dependency and the substitution would be that it breaks that functionality on existing systems, without having explicitly installed `gnuplot`.

I don't know what or if there is a best practice, as I say I'm learning, and I've not really thought this through. But like you are suggesting, would a `libqalculate-unwrapped` with no optional dependencies and substitutions, and a wrapped `libqalculate` with a `gnuplot` input added to the search path work?
The same again for `qalculate-{qt,gtk}-unwrapped` with a dependency on `libqalculate-unwrapped`, and a wrapped `qalculate-{qt,gtk}` with a `gnuplot` input added to the search path. This would have cached builds of the unwrapped packages and only require rebuilds of the lightweight wrappers when overriding `gnuplot` to `gnuplot-qt`, or just install `qalculate-{qt,gtk}-unwrapped` with an explicit `gnuplot-qt`, and it wouldn't break existing systems.
