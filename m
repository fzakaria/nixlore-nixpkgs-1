From: "Petingoso" <Petingoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Sat, 29 Mar 2025 12:23:33 +0000
Message-ID: <309327.c2763340967@nixpkgs.nixlore.dev>
In-Reply-To: <309327@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#issuecomment-2763340967
X-GitHub-Login: Petingoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, just looked at this. My only suggestion would be to keep the core package build in its own package(renamed to `olympus-unwrapped`, but pull all the wrappers into a separate package(which would take `olympus`), that way if someone is testing wrapper changes, they are not rebuilding the entire package every time. This also helps evaluations since things can be more easily split up and parallelized. It should be as simple as taking the wrapper logic from here into a new package, pulling this as an input to that package, and then doing the same wrapper logic. I hope that makes sense, and I would be glad to make a branch with code explaining what I mean if that is more helpful. Thanks for this big contribution to nixpkgs, as a celeste player I'd love to see this in-tree!

That makes sense, yes.
I might attempt to do that in, a few days, just have a few questions.
So it will be a meta package that refers to this one. And do I also commit and add the changes here or should I make this one the main only and make a new PR mentioning this one?
