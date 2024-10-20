From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcache-tools: fix udev patch to use bash from explicit path
Date: Sun, 20 Oct 2024 16:06:22 +0000
Message-ID: <350030.c2425084755@nixpkgs.nixlore.dev>
In-Reply-To: <350030@nixpkgs.nixlore.dev>
References: <350030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350030#issuecomment-2425084755
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > `git bisect` should tell you which commit broke your setup.
> > 
> > 
> > But wouldn't this then be to try to build the whole system somehow with a different revision of nixpkgs?
> 
> Yes.
> 
> > And what package this even is which breaks? It's somewhere in building `etc` or `udev-rules`, but how to test this directly from nixpkgs so I can utilize git-bisect?
> 
> It depends on how you build/deploy your system(s), but here's one way to do it: `nixos-rebuild build -I nixpkgs=/path/to/local/nixpkgs`

Interestingly this issue _does not happen_ anymore when I was once able to build it with my patch. Like, there is some state somewhere which is not getting built anymore, and I can again build my system against nixos-unstable bcache-tools.

What seems to be the common agreement in NixOS matrix channel is that the udev rules should always point to the binaries they need explicitly, but nobody still knows how this regression happened with bcache-tools.
