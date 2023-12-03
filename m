From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beamPackages.mixRelease: deterministic erlang builds
Date: Sun, 03 Dec 2023 15:21:40 +0000
Message-ID: <271288.c1837514380@nixpkgs.nixlore.dev>
In-Reply-To: <271288@nixpkgs.nixlore.dev>
References: <271288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271288#issuecomment-1837514380
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, basically what happysalada wrote.

We should perhaps also ping maintainers of affected packages to let them briefly check and opt for an override early if they know that there will be a breakage, such that they have time to fix.

When I completely disabled debugsymbols by default it took about 3 months until the broken packages have been recognized and the root cause identified. Then stripping got disabled by default and needs to be enabled by anyone who actually needs it, eg. to create a release in a minified OCI container.

This time we should work closer with affected maintainers before simply changing things.
