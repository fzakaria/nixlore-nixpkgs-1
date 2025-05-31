From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libqalculate: add wayland support with dependent gnuplot
Date: Sat, 31 May 2025 22:05:43 +0000
Message-ID: <411795.c2925806689@nixpkgs.nixlore.dev>
In-Reply-To: <411795@nixpkgs.nixlore.dev>
References: <411795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411795#issuecomment-2925806689
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Admittedly it maybe be bit early to try and jump ship from X, and I do use `xwayland-satellite` as a stop gap.

I read the README of this project and TBH I didn't understand fully what it does, but I guess it means you are capable of running X dependent programs in principal.

I tried to build a `libqalculate` derivation without the substitution linked above, and I noticed in the `qalc` shell, that indeed without a `gnuplot` in `$PATH`, the `plot` command acts weird:

```
(ins)> plot(x^2)

  warning: To avoid division by zero, the following must be true: x ≠ 0.
  picoliter·byte·tonne × x² = x² μg·B·L
```

I wonder whether upstream would have liked this UX to be a bit better. I personally think the ideal experience would be that a message would be written, saying something like "gnuplot is not available, residing to parsing the expression". Not only that, it would have been ideal if it would have searched in `$PATH` not only `gnuplot`, but also `gnuplot_qt`, and perhaps also it would have allowed changing the default `gnuplot` binary searched, via a user setting.

I created therefor:

- https://github.com/NixOS/nixpkgs/pull/412773

Which should make things a bit easier for you. If you agree with the ideas I presented above, I'd also recommend talking with upstream about it, as it is not only a NixOS issue. If they would apply a `$PATH` search, and also allow changing this `gnuplot` PATH search (imperatively via a user setting), we might decide to change the default behavior of our Nix expression to not apply this substitution by default.
