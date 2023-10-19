From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildEnv`: not referencing all of its inputs
Date: Thu, 19 Oct 2023 16:21:59 +0000
Message-ID: <261454.c1771323018@nixpkgs.nixlore.dev>
In-Reply-To: <261454@nixpkgs.nixlore.dev>
References: <261454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261454#issuecomment-1771323018
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This causes issues for us, as we ship the system-path (and all its dependencies) which are assumed
> to be sufficient for rebuild `buildEnv` with slight variations.

NixOS doesn't guarantee anything about incorporating build dependencies, unless you use [system.includeBuildDependencies](https://search.nixos.org/options?channel=23.05&show=system.includeBuildDependencies&from=0&size=50&sort=relevance&type=packages&query=system+dependencies), which you're probably not, because it involves *all* derivations' output. *all* of them, all the way to the bootstrap.

It would be great to have something that's more fine grained than that. I've put some thoughts here earlier.
- https://github.com/NixOS/nixpkgs/issues/180529

As for `buildEnv`, I think it's worth looking if it's possible to require fewer inputs. Adding useless output references increases everyone's closure size unnecessarily.
