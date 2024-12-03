From: "mitchallain" <mitchallain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: `runPhase` returns status
Date: Tue, 03 Dec 2024 19:13:54 +0000
Message-ID: <330751.c2515380882@nixpkgs.nixlore.dev>
In-Reply-To: <330751@nixpkgs.nixlore.dev>
References: <330751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330751#issuecomment-2515380882
X-GitHub-Login: mitchallain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am more concerned that the expectation of the community is roughly "stdenv invokes the default builder (i.e., `genericBuild`) with the `-e` shell option, and therefore I can suppress the option to suppress failing commands." I think this is roughly consistent with how CI pipelines invoke shells, so there's probably value in that consistency (even if it promotes the brittle `set +x` pattern)

Studying this a little more closely after several months, it may be better to make a change which exclusively affects devshells making the runPhase behavior more consistent with `nix build` (which uses `set -e`). I can't work on this immediately, but would suggest a rollback of this commit for now. Let me know if/how you'd like me to initiate that.
