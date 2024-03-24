From: "Slime90" <Slime90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add GPU support to btop
Date: Sun, 24 Mar 2024 22:48:50 +0000
Message-ID: <297487.c2016973828@nixpkgs.nixlore.dev>
In-Reply-To: <297487@nixpkgs.nixlore.dev>
References: <297487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297487#issuecomment-2016973828
X-GitHub-Login: Slime90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made 2 errors that led to this not working.

1. I made a typo in the nixpkgs config option attribute name, `rcom` instead of `rocm`, which led to the option not being evaluated. It makes sense to me now why this fails silently and does not error, but at the time I was not considering that possibility

2. As many others do, I am running nixos stable, with an overlay for selectively including unstable packages. I had forgotten (as I occasionally do) that nixpkgs options which are set do not apply to overlays for other versions of nixpkgs when configured in this specific way. 

I believe this issue can be closed, both unstable and master versions of the package are working w/ the option properly set in my unstable overlay. Sorry for the confusion and hopefully this helps someone else.
