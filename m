From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Thu, 27 Mar 2025 04:01:26 +0000
Message-ID: <309327.c2756564896@nixpkgs.nixlore.dev>
In-Reply-To: <309327@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#issuecomment-2756564896
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, just looked at this. My only suggestion would be to keep the core package build in its own package(renamed to `olympus-unwrapped`, but pull all the wrappers into a separate package(which would take `olympus`), that way if someone is testing wrapper changes, they are not rebuilding the entire package every time. This also helps evaluations since things can be more easily split up and parallelized. It should be as simple as taking the wrapper logic from here into a new package, pulling this as an input to that package, and then doing the same wrapper logic. I hope that makes sense, and I would be glad to make a branch with code explaining what I mean if that is more helpful. Thanks for this big contribution to nixpkgs, as a celeste player I'd love to see this in-tree!
