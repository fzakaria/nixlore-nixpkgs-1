From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Wed, 21 May 2025 12:52:38 +0000
Message-ID: <408414.c2897860814@nixpkgs.nixlore.dev>
In-Reply-To: <408414@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#issuecomment-2897860814
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The usage examples you've gone over in your initial PR comment would be great as more official documentation. Would that make sense in this PR or would you rather add it in a follow up?

---

> * This is currently setup to support a single package for each language only. This is intentional so that there is one well maintained grammar rather than _n_ of varying quality. Is there a strong argument for supporting multiple grammars for a single language? If so, `grammar-sources.nix` should change from a list to an attrset.

This is a good question. I'm curious how that would work? `tree-sitter.grammars.tree-sitter-javascript-2`? There are some good arguments you've said yourself for why it could be beneficial though:

> With tree-sitter usage becoming more widespread this may also provide a means to define grammars in one point, that can then be re-used and referenced across other tools in nixpkgs.

Different projects using Tree-sitter are likely at some point going to differ on which grammar to use for same language, not to mention that Tree-sitter grammars (unfortunately) frequently go unmaintained which leads to forks and new alternatives popping up. You also said:

> For example, there are a lot of grammars that have versions under the tree-sitter org but these are not what's packaged currently in nixpkgs. In some cases there are likely good reasons for this, others maybe not.

---

> Is there too much implicit behaviour? Specifically, does the auto-mapping from version to tag make sense for the majority use case, or should a more explicit declaration be preferred.

I think this is fine, it's good, intuitive behavior. It's also still possible to use a custom commit hash by changing the flake ref so I don't see any problems with it.
