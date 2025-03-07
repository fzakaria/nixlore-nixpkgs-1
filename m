From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Fri, 07 Mar 2025 17:57:11 +0000
Message-ID: <387173.c2707067577@nixpkgs.nixlore.dev>
In-Reply-To: <387173@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#issuecomment-2707067577
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the official policy of this project is, but if I were the maintainer I would ask for more granularity in the patches. It's quite hard to understand what is being done. Formatting changes, refactoring, and functional changes are all being done in a single commit.

If I were the maintainer, I would suggest the following:

First, auto-format the whole file as a single commit. It's not beneficial to have a mixture of styles.

Then have a sequence of commits that make one very specific logical change. Have separate commits for individual refactoring transformations, features added, features removed. etc. - at all times keeping the code, docs and tests in sync. 

Every commit should do one thing, and should have a detailed commit message explaining what is being done, and why it is necessary.

This would make your changes much more reviewer friendly - both now and for folks who want to understand the history of `dockerTools` in the future.
