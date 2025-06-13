From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Fri, 13 Jun 2025 15:03:20 +0000
Message-ID: <415259.c2970683502@nixpkgs.nixlore.dev>
In-Reply-To: <415259@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#issuecomment-2970683502
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Being able to batch these and similar low priority jobs together is absolutely a win for efficiency which lets them do substantially more work across a substantially greater set of PRS then they would otherwise.

To really benefit from the efficiency gain we'd have to drop the `pull_request_review` triggers and rely exclusively on `schedule`.

This may be safer from a security perspective too, since we won't be running workflows from the fork's context.

I don't feel strongly on if we should have a hybrid approach or exclusively use `schedule`, but the latter does sound simpler to reason about.
