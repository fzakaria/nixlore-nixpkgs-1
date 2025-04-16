From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ISSUE_TEMPLATES: remove the package request template
Date: Wed, 16 Apr 2025 15:47:19 +0000
Message-ID: <391926.c2810002102@nixpkgs.nixlore.dev>
In-Reply-To: <391926@nixpkgs.nixlore.dev>
References: <391926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391926#issuecomment-2810002102
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removing this template means that multiple people might end up attempting to package the same application

This happens anyway; people don’t always search for other PRs just as they don’t always search for package request issues. (In fact, we’ve had multiple cases where the same software was merged and packaged twice in‐tree without anyone noticing!)

I agree with @7c6f434c that when there is active intent to package something and it’s elaborate enough to not be done quickly it makes sense to have a tracking issue for that – though opening a draft PR is another good option, as contributors searching for PRs is more likely than issues anyway.

This PR was not meant as a referendum on having any GitHub issues about missing packages or issues with packaging some software or packaging efforts in process, but rather about whether we want to have a ready‐made template encouraging end‐users to use GitHub issues to request arbitrary software, and deal with the results of the incentives for contributors that produces. If there is a packaging request issue that is substantively different from the average results of filling out the ready‐made form, I don’t think this issue should be used as justification to close it.

That said, NixOS has enough users that the use of this issue template basically meant we could expect a packaging request to exist eventually for essentially every piece of software in the world. That’s not really helpful since the Nixpkgs issue tracker is not well‐suited to keeping track of all software that exists.

> and it also stifles the ability for people who are downstream consumers _but not developers themselves_ from requesting an application. I have an extensive NixOS configuration, but I know nothing about how to actually Package an application. I wanted to request OCCT - They just released a Linux build. I can not do that, and I have no real place to ask for it any more. Someone mentioned Discourse, but that has a higher barrier of entry compared to the GitHub account that I already have, further discouraging making package requests

FWIW, the NixOS Discourse lets you log in with GitHub, and is our primary venue for non‐real‐time user support. We should lower the barrier to entry of it where possible, since Nixpkgs GitHub issues aren’t the ideal venue for many needs of non‐contributors anyway.

> And ultimately _does not solve the issue mentioned above_. If a package request is made there and someone adds it but doesn't maintain it, now it's harder to track the whos whats and wheres.

Package requests are closed after packages are added, so I don’t think they add any value for tracking whether a package is maintained or not. If a package that has been added has maintenance issues (e.g. not getting updated), then that should be tracked as a separate issue, and still can be.

> And I think it is also valuable to bring forward that a lot of software in nixpkgs that gets used by thousands of people was added exactly like this.

I agree, but I think that such software is likely to be added regardless of tracking issues. Software that is very popular will come up a lot on the Discourse, on Matrix, or even in passing in other packaging issues, so interested contributors are likely to become aware of its existence. Since our contributors are also our users, they’re also likely to want popular software themselves. If it’s non‐trivial to package, then at that point opening an issue for coordination makes sense.
