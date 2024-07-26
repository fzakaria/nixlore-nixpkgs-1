From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ffmpeg` -> `frei0r` -> `opencv` -> `ffmpeg` circular dependency
Date: Fri, 26 Jul 2024 19:08:31 +0000
Message-ID: <330181.c2253319759@nixpkgs.nixlore.dev>
In-Reply-To: <330181@nixpkgs.nixlore.dev>
References: <330181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330181#issuecomment-2253319759
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> final: prev: {
>   ffmpeg = final.ffmpeg-full.override {
>     frei0r = final.frei0r.override {
>       opencv = final.opencv.override {
>         ffmpeg = prev.ffmpeg;
>       };
>     };
>   };
>   # instead of
>   # ffmpeg = final.ffmpeg-full;
> }
> ```

It ought to be enough to just `ffmpeg-full.override { frei0r = prev.frei0r; }`.

> It seems that `chromaprint` actually explicitly depends on `ffmpeg_6` instead of `ffmpeg`, so there is no infinite recursion in that case (although it still ends up including two instances of `ffmpeg` in its closure).

That might be the case currently but we strive to keep everything using the maximum version of ffmpeg.

> Of course, this isn't a very nice fix, because the resulting packages end up building and using multiple instances of `ffmpeg`/`opencv`.

You need at minimum two ffmpeg instances in any case: A "bootstrap" instance and the actual instance.

We already do this: In the case of ffmpeg-full, the "bootstrap ffmpeg" is `ffmpeg`. That's why overriding `ffmpeg = ffmpeg-full` causes a cycle.  
We actually do this twice as some deps of the regular (non-full) ffmpeg variant also depend on ffmpeg. That's what `ffmpeg-headless` was invented for.

So what you actually want to do is overlay the "bootstrap ffmpeg" and `ffmpeg` separately and then pass the bootstrap instance to any dependency of ffmpeg which itself depends on ffmpeg.

I've been meaning to make `opencv` and friends depend on `ffmpeg-headless` too such that `ffmpeg-full` does not depend on `ffmpeg` and `ffmpeg-headless` thereby becomes this "bootstrap ffmpeg". I'm not sure whether these themselves require deps only present in non-headless `ffmpeg` though and haven't found the time yet.   

> I wonder what is the idiomatic way to fix such issues in nix/nixpkgs?

There is no idiomatic fix for this. Circular dependencies are not allowed period.

That's why bootstrap is quite complex.
