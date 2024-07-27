From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ffmpeg` -> `frei0r` -> `opencv` -> `ffmpeg` circular dependency
Date: Sat, 27 Jul 2024 00:19:03 +0000
Message-ID: <330181.c2253670680@nixpkgs.nixlore.dev>
In-Reply-To: <330181@nixpkgs.nixlore.dev>
References: <330181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330181#issuecomment-2253670680
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From the names of `ffmpeg-headless`, `ffmpeg` and `ffmpeg-full` (and from how `ffmpeg` is normally packaged in other distros), I was under the impression that these variants of ffmpeg were all "user-facing" variations with different feature sets.
> 
> Instead, it seems that these names were also co-opted for the bootstrapping process (which is arguably an internal implementation detail of nixpkgs). It seems to me, that the bootstrapping logic and the user-facing `ffmpegVariant` classification ought to be decoupled.

It's both: User-facing and bootstrapping.

While it was originally born out of the necessity for bootstrap, `ffmpeg-headless` is also useful to minimise closure size.  
A server deployment has no need for i.e. SDL. This is also relevant for components that depend on ffmpeg/libav such as e.g. a service that generates thumbnails; such applications do not need to be able to capture Xorg windows.

> Also, in this case, you should get **at most** one "extra" instance of `ffmpeg` instead of two.

That is not caused by separating the `ffmpeg-bootstrap` but rather by using the same instance of ffmpeg to build the regular `ffmpeg`'s and `ffmpeg-full`'s deps.

In fact, this would cause you to require an additional instances of ffmpeg in closures where ffmpeg-headless is present.

> It might be better to keep `ffmpeg-headless` and the (hypothetical) `ffmpeg-internal-bootstrap` as separate names, even if `ffmpeg-headless` is essentially just an alias for `ffmpeg-internal-bootstrap` (unless the user overwrites/overrides it, of course).

I had that idea in my head too. I see it as the best solution to your little problem here.

Making `ffmpeg-bootstrap = ffmpeg-headless` would also prevent the +1 instance issue I mentioned.
