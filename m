From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mold with libtbb version 2021.9.0 or older is unstable
Date: Thu, 04 Apr 2024 19:53:47 +0000
Message-ID: <301387.c2038090740@nixpkgs.nixlore.dev>
In-Reply-To: <301387@nixpkgs.nixlore.dev>
References: <301387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301387#issuecomment-2038090740
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben My actual configuration for compiling `hyprland` is quite a bit more complicated than the included snippet and difficult to replicate without including large chunks of my system flake, so there may be some confounding factors that trigger the behavior.

Nevertheless, the notice about instability with older version of `tbb` comes directly from the `mold` source:

https://github.com/rui314/mold/blob/81b714c4f3ddea24ed7596170086bef5ac4a35c0/common/signal-unix.cc#L65-L71

So it seems like a good idea to update `tbb`, plus it fixes the issue for me.
