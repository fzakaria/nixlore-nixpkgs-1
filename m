From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-meta: add a teams attribute
Date: Sun, 06 Apr 2025 04:45:35 +0000
Message-ID: <394797.c2781217956@nixpkgs.nixlore.dev>
In-Reply-To: <394797@nixpkgs.nixlore.dev>
References: <394797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394797#issuecomment-2781217956
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgive me if I'm missing something obvious, but I thought teams were just a fancy way to make a list of maintainers. Every package seems to use `lib.teams.team.members`, which is a list of attrs, and is thus accepted by the `check-meta` in HEAD.

If we started adding the top-level team attribute instead of `team.members`, (no package currently does this, to my knowledge) we'd probably break every consumer of `meta.maintainers`, which includes the package search, `nix-owners`, and probably some more software.
