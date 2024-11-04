From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-auth: package improvements
Date: Mon, 04 Nov 2024 07:56:56 +0000
Message-ID: <353166.c2454031089@nixpkgs.nixlore.dev>
In-Reply-To: <353166@nixpkgs.nixlore.dev>
References: <353166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353166#issuecomment-2454031089
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't tested it, but the changes LGTM!
> 
> A reminder for the next update: as [ente-io/ente#3334 (comment)](https://github.com/ente-io/ente/pull/3334#event-14880245912) was merged, we'll need to update the binary name and possibly the icons too.

Maybe we should include the rename of the binary and desktop id in this PR already so back porting 4.0.3 to NixOS 24.11 will not become a breaking change?

Edit: It probably makes more sense to create an alias script `ente_auth` when backporting 4.0.3 to NixOS 24.11 (so not in this PR), that prints a deprecation notice informing about the rename (and about the alias going away in 25.05). Ideally that alias wouldn't be in unstable then (or maybe removed after a few weeks), though I wonder where it's best to place it to avoid future conflicts on automatic backport PRs. We could also keep the alias in both NixOS 24.11 and unstable for a while and remove it from unstable a month or so before the 25.05 branch-off.
