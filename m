From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: increase limit of PR reviewers and assign first few if too many
Date: Fri, 11 Jul 2025 15:25:24 +0000
Message-ID: <422380.c3062735253@nixpkgs.nixlore.dev>
In-Reply-To: <422380@nixpkgs.nixlore.dev>
References: <422380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422380#issuecomment-3062735253
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potential options other than random selection:

*  Select all the teams from the set, pick 15 random ones if there are more than 15 (impossible currently, since there are not more than 15 teams), ping those, and then randomize the individual owners for any remaining slots. The rationale is that organized teams like the security team are usually more important to get pinged.

* Select 15 owners deterministically based on how early they appear in `ci/OWNERS`, i.e., we will always prefer pinging an owner that appears earlier in the file if we have to pick. It’s already mostly ordered by importance, we could codify that explicitly.
