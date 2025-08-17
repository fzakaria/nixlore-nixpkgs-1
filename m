From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Sun, 17 Aug 2025 13:54:59 +0000
Message-ID: <425040.c3194402277@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3194402277
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My TLDR of the discussion:

> now I'm wondering what's the proper way to request packages for NixOS/nixpkgs?

The proper channel to request inclusion of a package into Nixpkgs is a **Pull Request**.

If you want to see a package included in Nixpkgs, start a Draft PR. Do as much as you can, which might not be much - and then ask for help in the appropriate channels. These PRs have the same kind of visibility as issues, but they don't create the same incentives: While an issue encourages *other* people to open PRs, in which they must become maintainers, ... which leads to all the problems mentioned here - a PR encourages others to *review* and help the requester to learn and become a contributor themselves.

Imho, the most important question we'll need to answer is: How can we *redirect* people from creating "package request issues" to creating pull requests instead?

Here's an idea:
- Create an issue template for package requests.. because people *will* go that route.
- Make it very clear in that template, that the issue is not the right way to do it and provide alternatives.
- Implement CI to auto-close these kinds of issues, if they were indeed created.

We should then find a proper way of dealing with the existing issues. So far, because package requests were "valid", the only proper way to deal with such an issue was.. to "solve" it by packaging. There were no grounds to close these issues on. We should explicitly provide alternatives to dealing with these, aka a set of rules by which these package requests can be closed.

As a starter, I propose to just close these issues immediately:
- labeled `0.kind: packaging request`
- labeled `2.status: stale`
- with 0 reactions and 0 comments

That's currently [550 issues](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue%20state%3Aopen%20reactions%3A0%20comments%3A0%20label%3A%220.kind%3A%20packaging%20request%22%20label%3A%222.status%3A%20stale%22).

Even with all the arguments brought up in favor of package request issues, the closing of these should be uncontroversial. Clearly there is no interest other than from a single person for these packages.

In fact, I consider these uncontroversial enough that I will start closing these immediately - keeping these open really makes no sense.
