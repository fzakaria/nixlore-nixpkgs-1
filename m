From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stevenblack-blocklist: add ipv6 support
Date: Sat, 25 Jan 2025 04:04:58 +0000
Message-ID: <374656.c2613766451@nixpkgs.nixlore.dev>
In-Reply-To: <374656@nixpkgs.nixlore.dev>
References: <374656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374656#issuecomment-2613766451
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Fair enough, I only say that because that's how I tend to see feature-flag behaviour in Nix derivations. There are numerous examples of this way which is why I preferred going about it that way as well.
> 
> Yea, I see this too. It kind of grates me.
> 
> > ... To me, this means that we should either forgo allowing .package to be mutated, or we should use the module system to assign the package if enableIPv6 is true, which would then force an evaluation warning for conflicting priorities, forcing the user to choose one or the other.
> 
> I wonder if the best way to go about this might be to have a `networking` option that does the hosts file rewrite (we can even include automatic NAT64 translation!), which also avoids the need for separate packages or modifications to `stevenblack-blocklist` at all. I propose tentatively `networking.rewriteHostsForIPv6`, or moving all the hosts options to a submodule `networking.hostsFile` because at this point it probably should be. How does that sound?

Hmm, the main problem I can see is in regards to closure size. Every hosts file would increase by quite a lot, and there wouldn't be a good way for such an option to "check" if a hosts file supports IPv6 entries or not. It's not a bad idea overall, but it would definitely need some things ironed out.
