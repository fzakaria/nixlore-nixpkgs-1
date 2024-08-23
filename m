From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTest.nix-upgrade: init
Date: Fri, 23 Aug 2024 07:40:04 +0000
Message-ID: <335672.c2306486541@nixpkgs.nixlore.dev>
In-Reply-To: <335672@nixpkgs.nixlore.dev>
References: <335672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335672#issuecomment-2306486541
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The NixOS upgrade does not use nixos-rebuild switch due to the cost+annoyance of the instantiation needing
> > system.includeBuildDependencies.
> 
> You could technically list statically the dependencies required like installer tests does it, if you really wanted to test it this way.

I did this in the past in other projects but it is a bit brittle because it can change over time depending on what you rebuild. It's ok if the installer tests do this, but here we don't need to test this part as well as we are mainly interested in nix database state.
