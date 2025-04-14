From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-meta: add a teams attribute
Date: Mon, 14 Apr 2025 05:35:49 +0000
Message-ID: <394797.c2800521583@nixpkgs.nixlore.dev>
In-Reply-To: <394797@nixpkgs.nixlore.dev>
References: <394797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394797#issuecomment-2800521583
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some pair programming in Carlsbad for this one. :-)

A few notes:

- It's now backwards-compatible with existing GH mentions. Maintainer pings should work if the maintainers are teams, by pinging individual maintainers within the team.
- There's a new maintainer script, `maintainers/scripts/get-maintainer-pings-between.sh`, which does as advertised: gets the maintainers that will be pinged by forking off two worktrees and evaluating nixpkgs between the two given git revisions. (This logic was borrowed from the GH Actions config).
- search.nixos.org will need new logic to show teams if this is merged. The maintainers in a team will currently not show up there.
