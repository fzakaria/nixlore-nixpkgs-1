From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dangerzone: init at 0.9.1
Date: Mon, 08 Dec 2025 14:06:50 +0000
Message-ID: <405920.c3627105924@nixpkgs.nixlore.dev>
In-Reply-To: <405920@nixpkgs.nixlore.dev>
References: <405920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405920#issuecomment-3627105924
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NixOS/nixpkgs-core -- could you rule on the introduction of `fetchMazetteDeps`?

I only very briefly looked at things here and the following is my own opinion, not a core team statement:

It doesn't seem like local decision making by seeking consensus has hit its limits here, I don't believe there is a core team statement or decision needed. You're blocking the PR for good reasons, nobody really opposed you on that matter, yet. I think you need more input to the discussion, getting to the ground of what's that `mazette` thing and then looking for a consensus decision together.

I looked at mazette briefly, and it looks like it's effectively just a dependency manager for that upstream itself. Notably, the dependencies themselves don't (need to) use the same thing, this just downloads their GitHub release artifacts. They don't have a package.json or whatever, it's very different from yarn. It's only a handful of dependencies in there, of which at least half are already packaged in Nixpkgs - this is really just a case of packaging these things in Nixpkgs and providing them as dependencies.

With the limited information I am operating on here, I fully agree with blocking on that matter.
