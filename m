From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: added support for plugin alias handling
Date: Wed, 18 Jun 2025 18:48:02 +0000
Message-ID: <417247.c2985359390@nixpkgs.nixlore.dev>
In-Reply-To: <417247@nixpkgs.nixlore.dev>
References: <417247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417247#issuecomment-2985359390
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the contribution!
> 
> When I was reading the diff, I feel like this script had become too complex to grasp on a quick glance.
> 
> I thought about rewriting `installCheckPhase` script in Python or some other more readable language, but IMHO it's unnecessary to introduce another dependency to the Caddy during build time (since whoever is using `caddy.withPlugins` is almost guaranteed to hit a rebuild).
> 
> Before this PR, errors raised for using go.mod alias look like this:
> 
> ```
>        > Running phase: installCheckPhase
>        > Plugin "github.com/caddy-dns/netcup=github.com/oltdaniel/caddy-dns-netcup" not found in build:
>        >   specified: "github.com/caddy-dns/netcup=github.com/oltdaniel/caddy-dns-netcup@v0.0.0-20250609190907-1de4cf24d747"
>        >   plugin does not exist in the xcaddy build output, open an issue in nixpkgs or upstream
> ```
> 
> Since the error is caused by `installCheckPhase`, allowing advanced users to disable the check or bring their own `installCheckPhase` script might be more sensible and it'll definitely be easier to maintain.
> 
> Maybe change the error to something like this?
> 
> ```
>        > Running phase: installCheckPhase
>        > Plugin "github.com/caddy-dns/netcup=github.com/oltdaniel/caddy-dns-netcup" not found in build:
>        >   specified: "github.com/caddy-dns/netcup=github.com/oltdaniel/caddy-dns-netcup@v0.0.0-20250609190907-1de4cf24d747"
>        >   plugin does not exist in the xcaddy build output:
>        >   - if you are using `go.mod` alias or other advanced usage(s), set `doInstallCheck = false` or write your own `installCheckPhase` in `caddy.withPlugins` call
>        >   - if you are sure this error is caused by packaging, or caused by caddy/xcaddy, raise an issue with nixpkgs or upstream
> ```
> 
> This way we can keep the borderline unreadable check script ;) and "resolve" this issue... What do you think?
> 
> cc @vincentbernat

To test the forked plugin I also used the override the installCheckPhase way and that worked. I was not familiar with the go ecosystem, so if we don't go with this PR to support aliases, then an improved error message that says "to use an alias override the installCheckPhase or disable it" would also be ok I think. 
Replacing a plugin with a forked one is probably a temporary situation in most cases I think.
