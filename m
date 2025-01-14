From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] lockbook-desktop: 0.9.15 -> 0.9.16
Date: Tue, 14 Jan 2025 19:55:34 +0000
Message-ID: <373822.c2590985363@nixpkgs.nixlore.dev>
In-Reply-To: <373822@nixpkgs.nixlore.dev>
References: <373822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373822#issuecomment-2590985363
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Open to advice on what I should be testing generally.

Sure :)

> * on lockbook's end we QA'd this release pretty thoroughly, but I imagine you're saying something nix specific may have broken?

Yes, this is only about nix specific stuff. You never know - dependencies between master and release-24.11 might be different, so at least the build should be tested. I assume once it builds and you propose this as an upstream dev, I don't need to spend time running it or anything - you'll have taken care of that.

But we need to test it builds, so we're not breaking anyone updating.

> * I figured if it's some category of defect in our nix expression CI will catch the build breakage

Well, that's the point: nixpkgs CI does **not** build. Currently, at least.

> * If something is wrong in a dependency then that dependency, once fixed, would trigger a rebuild of our package.

Yes, but lockbook itself could also be broken for a specific dependency on a certain version. In that case, this would need investigation.

> Also wouldn't mind feedback on what the most nix-friendly way to delivery small updates often to our community is. I waited about 6 hours for @r-ryantm pickup our changes, but figured a pr like this may be faster. But I don't want to increase load on nix committers, and I'm not sure it actually is faster. So open to advice on that front as well.

Yeah, not sure how fast r-ryantm is going to do that either. If you're opening a PR yourself, I think it's easier for both you and the reviewer to put lockbook and lockbook-desktop into one PR, two separate commits.

If you then run a nixpkgs-review on the PR (wait for CI's Eval to be through first, so you don't have to eval locally) and post the result, a potential reviewer might be ready to merge already. I would.

You could also add some labels like "approved by package maintainer" and "upstream developer", that would make the PR more discoverable and give reviewers a hint directly.

Also good would be to post a link to the release notes / changelog in the body of the PR, that helps reviewers check the changes for breaking changes when backporting etc.

I'm sure as an upstream developer + package maintainer you have all of those changes on your radar anyway, but it helps making the reviewer aware of that.

> We also release fairly often. 

Feel free to request review from me for your simple update PRs, ideally with the info above :)

(I like request review more than a ping by name in that case)
