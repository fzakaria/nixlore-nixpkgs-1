From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ffmpeg` -> `frei0r` -> `opencv` -> `ffmpeg` circular dependency
Date: Fri, 26 Jul 2024 21:11:57 +0000
Message-ID: <330181.c2253512172@nixpkgs.nixlore.dev>
In-Reply-To: <330181@nixpkgs.nixlore.dev>
References: <330181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330181#issuecomment-2253512172
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It ought to be enough to just `ffmpeg-full.override { frei0r = prev.frei0r; }`.

No, it seems that
```nix
overlay = final: prev: {
  ffmpeg = final.ffmpeg-full.override {
    frei0r = prev.frei0r;
  };
};
```
still causes an infinite recursion. AFAIK, this happens because `callPackage` essentially uses the packages from `final` when filling the dependency arguments. This means that `prev.frei0r` is the "previous" version of the package **definition** itself, but it still receives `final.opencv` (and `final.ffmpeg`) as its inputs.

I guess, the actual "correct" way to do this would be something like
```nix
final: prev: {
  ffmpeg = final.ffmpeg-full.override (prev1: {
    frei0r = prev1.frei0r.override (prev2: {
      opencv = prev2.opencv.override {
        ffmpeg = prev.ffmpeg;
      };
    });
  });
}
```
so that only the innermost `ffmpeg` is actually pinned, and any other `override`s applied to `frei0r` inside `ffmpeg` and `opencv` inside `frei0r` aren't lost. But realistically, this won't matter in 99% of cases. You could also just overwrite the top-level `opencv` derivation.
```nix
final: prev: {
  ffmpeg = final.ffmpeg-full;
  opencv = prev.opencv.override { ffmpeg = prev.ffmpeg; };
}
```

---

> So what you actually want to do is overlay the "bootstrap ffmpeg" and `ffmpeg` separately and then pass the bootstrap instance to any dependency of ffmpeg which itself depends on ffmpeg.

Isn't this a bit problematic, since you'd need to manually enumerate all the relevant packages, no?

From the names of `ffmpeg-headless`, `ffmpeg` and `ffmpeg-full` (and from how `ffmpeg` is normally packaged in other distros), I was under the impression that these variants of ffmpeg were all "user-facing" variations with different feature sets.

Instead, it seems that these names were also co-opted for the bootstrapping process (which is arguably an internal implementation detail of nixpkgs). It seems to me, that the bootstrapping logic and the user-facing `ffmpegVariant` classification ought to be decoupled.

So instead of
```mermaid
graph RL;
    bd{{Minimal Dependencies}};
    bd --> FH[ffmpeg-headless];

    FH --> gd{{GUI Dependencies}};
    gd --> FN[ffmpeg];
    bd --> FN;

    FN --> fd{{Full Dependencies}};
    fd --> FF[ffmpeg-full];
    gd --> FF;
    bd --> FF;
```
the dependency graph should look something like this:
```mermaid
graph RL;
    bd{{Minimal Dependencies}};
    bd --> FB[ffmpeg-internal-bootstrap];
    bd ----> FH[ffmpeg-headless];

    FB --> gd{{GUI Dependencies}};
    gd --> FN[ffmpeg];
    bd --> FN;

    FB --> fd{{Full Dependencies}};
    fd --> FF[ffmpeg-full];
    gd --> FF;
    bd --> FF;
   
    style FB stroke-dasharray: 5 5;
```
Where `ffmpeg-internal-bootstrap` is a special derivation that should only be used by packages like `frei0r` and `chromaprint` that can't be linked to the "proper" version of `ffmpeg` due to dependency cycles.

This way, the user can overwrite/override the user-facing `ffmpeg-headless`, `ffmpeg` and `ffmpeg-full` derivations without breaking the bootstrapping logic. Also, in this case, you should get **at most** one "extra" instance of `ffmpeg` instead of two.

> I've been meaning to make `opencv` and friends depend on `ffmpeg-headless`

Having a separate "headless" variant might still be useful for end users (e.g. for ultra light server/embedded deployments). It might be better to keep `ffmpeg-headless` and the (hypothetical) `ffmpeg-internal-bootstrap` as separate names, even if `ffmpeg-headless` is essentially just an alias for `ffmpeg-internal-bootstrap` (unless the user overwrites/overrides it, of course).
