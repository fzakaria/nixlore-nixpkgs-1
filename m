From: "chopper2000uk" <chopper2000uk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libqalculate: add wayland support with dependent gnuplot
Date: Sun, 01 Jun 2025 17:36:52 +0000
Message-ID: <411795.c2927594785@nixpkgs.nixlore.dev>
In-Reply-To: <411795@nixpkgs.nixlore.dev>
References: <411795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411795#issuecomment-2927594785
X-GitHub-Login: chopper2000uk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I totally agree with `qalc` being more informative. 

As far as your change, obviously I'm biased in my requirements. So take what you think would be beneficial.

Whilst clearer on `libqalculate`s `gnuplot` dependency, I'm not sure it gains much on what I currently have:
```nix
overlays = [ 
(final: prev: {
  gnuplot = prev.gnuplot.override {
    withQt = true;
  };
})
];
```
note: `gnuplot = prev.gnuplot_qt` causes infinite recursion.

The default for compatibility would still use the non `qt` version of `gnuplot`, so the only version cached will be the same as it is currently, requiring a local builds. Also any `gnuplot` rebuild will trigger a `libqalculate` rebuild, as it currently does, along with the chain of all the packages dependent on it. I'm not too sure if that should be the case for an optional dependency, or at lease triggering a full rebuild. Arguably as you say if it was a configuration option it wouldn't be an issue.

I was wondering if something kinda like this:

https://github.com/chopper2000uk/nixpkgs/commit/dddfafb7d1d4078bab461f1e64bb8d8c7b4e7f27

In conjunction with the overlay above this would only trigger a local build of `libqalculate`, the thin wrapper that sets the `$PATH` and leverages the cached build of `libcalculate-unwrapped`. All packages that depend on `libqalculate` like `qalculate-{gtk,qt}` would utilise this version with the wrapped path to `gnuplot-qt`.

Either way interested in your opinion.
