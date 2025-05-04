From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-modules: keep things sorted
Date: Sun, 04 May 2025 11:41:43 +0000
Message-ID: <401492.c2849167414@nixpkgs.nixlore.dev>
In-Reply-To: <401492@nixpkgs.nixlore.dev>
References: <401492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401492#issuecomment-2849167414
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is unclear to me whether there is any locale which we can reliably expect to exist on all devs systems. But apparently we already use C.UTF-8 at one place so using it everywhere does not seem worse.

C.UTF-8 is exactly the one "locale" we can rely on. Just `C` would be even more reliable, but I guess `C.UTF-8` is enough nowadays.

> I would argue that if we want to enforce sorting in a human edited file then we need CI to enforce it. What command did you use to do the sorting?

CI already enforces it! It's the "keep-sorted" workflow: https://github.com/NixOS/nixpkgs/actions/runs/14646951951/job/41103466827?pr=401492

To run it locally, just do `nix-shell -p keep-sorted` and then `keep-sorted <path>`. It will sort automatically according to the configuration comment.

> Our previous approach was: add at random position to avoid merge conflicts as much as possible. But sorting alphabetically achieves a similar goal. Main disadvantage I see is that sometimes it makes sense to sort packages topically and of course enforcing it in CI will annoy people.

Yeah, the upside isn't that big. If "random position to avoid merge conflicts" is the idea, maybe we should explicitly mention that instead. It is the same approach mentioned in the release notes - and there I sure don't have the problem of figuring out where to put stuff. Aka, as someone who wants to do stuff "right", a comment telling me "hey, put it in a random spot" would 100% help my first interaction with that file.
