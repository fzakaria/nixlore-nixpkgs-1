From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci(Check cherry-picks): gracefully fail when original commit hash cannot be identified
Date: Wed, 10 Apr 2024 21:28:09 +0000
Message-ID: <303192.c2048464422@nixpkgs.nixlore.dev>
In-Reply-To: <303192@nixpkgs.nixlore.dev>
References: <303192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303192#issuecomment-2048464422
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. I think we should probably try and avoid processing (and emitting any output) for any commits that don't look like cherry-picks, both for speed and clarity. The reason it was breaking is just because my recent method of using `<<< "$(...)"` for the iteration will emit an empty string when no matching commits are found.
