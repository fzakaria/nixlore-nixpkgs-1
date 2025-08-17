From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Sun, 17 Aug 2025 09:11:17 +0000
Message-ID: <419255.c3194248787@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3194248787
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thank you for the huge amount of work you’ve put into this PR — it’s clear you’ve invested a lot of thought and effort. What I’m saying below comes from a place of support for this PR.

That said, a PR of this size is very challenging for us to review effectively. Even with its good documentation, 5k lines of code in one go is almost unreviewable, and it increases the risk of bugs slipping in unnoticed. For us to maintain quality, we really need changes to be structured in smaller chunks.

You mentioned that the build helper needs all the pieces to function and has only e2e tests — but from our perspective, this suggests the code could benefit from more modularity. Smaller, well-defined units with corresponding unit tests would not only make it easier for us to review but also make the system more maintainable in the long term.

One possible path would be:

- Extract the documentation as its own PR (as you suggested).
- Break the implementation into logical modules that can be tested and merged independently. (seems the architecture was planned in a modular manner after all)
- Start with the core building block(s), with unit tests, and then layer additional functionality in follow-up PRs.

If we can break this into smaller pieces, it’ll make it much easier for the community to give it the review it deserves and get it merged faster.
