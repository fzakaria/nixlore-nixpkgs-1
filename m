From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xpraWithNvenc
Date: Mon, 16 Dec 2024 16:41:18 +0000
Message-ID: <363390.c2546118376@nixpkgs.nixlore.dev>
In-Reply-To: <363390@nixpkgs.nixlore.dev>
References: <363390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363390#issuecomment-2546118376
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I do not understand why the version was bumped if the package is broken
> 
> I also don't know why no action (marking as broken etc.) was taken during the bump that initially broke it.
> 
> The reason for the bumps is that the `xpraWithNvenc` bump is a byproduct of bumping `xpra` which was working the whole time and is needed in a recent version if the other systems you interface with have recent xpra versions (not to mention security aspects).
> 
> For easy reference, here are the last bump PRs: #354429, #346860, #332295, #303930 (note that all of them mention that `xpraWithNvenc` was already broken before)

I do not really understand the error it is still throwing at me when I build it. It comes up with a file not found error, then when I substitute ./ for $src, it still says file not found (despite its clear existence...). I wonder if buildPythonApplication got updated and is doing something weird. The next thing I will try is not using buildPythonApplication but instead using a regular stdenv build and just change the build phase to use setup.py.
