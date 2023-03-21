From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Interface for optional unfree dependencies
Date: Tue, 21 Mar 2023 23:30:33 +0000
Message-ID: <295032.c1988792960@nixpkgs.nixlore.dev>
In-Reply-To: <295032@nixpkgs.nixlore.dev>
References: <295032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295032#issuecomment-1988792960
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the current nixpkgs, this seems quite hard to achieve without some sort of overlay which would replace each free version with the closest unfree version of a software.
With a future nixpkgs relying on a module system, this is somewhat trivial.

In all the cases, before discussing "unfree" dependencies, there must be probably a discussion on how a end-user discovers optional dependencies for a tool beyond reading the source code and how to present the multiple options.

Then, once we have a solution taking into account this problem, we can solve the optional *unfree* dependency problem by applying this policy thing.

Though, it will introduce an extra headache and something that I suppose will be annoying for end-users: there is no cache for those packages, so it means rebuilding most of the time each time the dependency has to be rebuilt. I personally want to avoid this.

So any policy should reflect the tension between local rebuilds and "optional unfree" or unfree packages.
