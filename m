From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgal: 5.6.2 -> 6.0.1
Date: Tue, 19 Aug 2025 17:13:37 +0000
Message-ID: <381225.c3201552888@nixpkgs.nixlore.dev>
In-Reply-To: <381225@nixpkgs.nixlore.dev>
References: <381225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381225#issuecomment-3201552888
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can I do anything to speed this up?

I'd defer to the maintainer of the package, especially for the decision to accept a co-maintainer, so I'd rather not merge this myself. I'd also defer to the author of this PR on whether they still want to be added ...

What you _can_ do, however:

- Verify that (the rebased) patch still works against latest unstable
- Verify that no dependent package breaks because of this
  > - [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`.

---

After that, if nobody else gets around to respond, you could also put up a new PR ([this author has indicated they were open to someone taking over](https://github.com/NixOS/nixpkgs/pull/409444#issuecomment-2919556629)). In that case, please only do the version update, so that we don't volunteer them against their will.

If you decide to do that, feel free to tag me into the review, I would merge a simple version update like that, usually after a week of waiting for the maintainer.

An even more low-stakes option would be to not update the default version from 5->6, but just offer cgal_6 as a separate package, but for a library like cgal, that would usually only be done if at least one application package in nixpkgs uses it. 

So I'd go for the version update, fully test dependents, but then not even keep version 5 around unless some package fails to build with version 6.
