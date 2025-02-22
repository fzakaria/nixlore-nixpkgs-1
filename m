From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: fix condition for readwritepaths
Date: Sat, 22 Feb 2025 10:19:49 +0000
Message-ID: <372164.c2676134807@nixpkgs.nixlore.dev>
In-Reply-To: <372164@nixpkgs.nixlore.dev>
References: <372164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372164#issuecomment-2676134807
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JonathanLorimer have you confirmed that it is indeed this PR that causes this? i.e. when you update to the commit right before this PR (so a45e3bcce4ded81a698a9980a987339d3b394068) does it still work? And when you go to this PR (c1bf44ab555d19da17c8566a8df805a1ddef1f5c) it breaks?

If that's really the case, then the only I thing I can image could have happened is that the changed condition took `ReadWritePaths` away for you... which the assumption was, is not needed when `StateDirectory` is set. But maybe this assumption is wrong when symlinked like that? Wild speculation, so far. First we need to confirm that it's really this PR breaking it.
