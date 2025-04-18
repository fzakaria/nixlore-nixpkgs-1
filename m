From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/flashprog: Enable depending NixOS modules
Date: Fri, 18 Apr 2025 22:25:45 +0000
Message-ID: <389346.c2816285397@nixpkgs.nixlore.dev>
In-Reply-To: <389346@nixpkgs.nixlore.dev>
References: <389346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389346#issuecomment-2816285397
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > flashprog uses the libraries libjaylink and libftdi as you can see. So in order to use the hardware without being root it's needed to enable the udev rules, which is what I think an user expects when they enable the flashprog module.
> 
> that’s not mentioned anywhere visible and already requires some more understanding what each of the modules do. It would very much help to include such reasoning in a commit message (and therefore in the PR).

I've added most of my comment as description to the last commit. I think that should be good enough.

 
> > Why is that? Please state a reason
> 
> I’m not happy with breaking the use case of people using `flashprog` (even maybe on a non-nixos system or for people on nixos not using the module) in a very subtle way that would be annoying to debug. I don’t feel qualified to make a final decision here. I’m also not using this software in any way.

Nothing breaks because flashprog depends on libftdi anyways. This is just deduplicating the udev rules since libftdi ships the same and thus they would conflict. Also, flashprog upstream might remove them in the future as well. Not in the near future but at some point. So you may consider that as a preparation step.
