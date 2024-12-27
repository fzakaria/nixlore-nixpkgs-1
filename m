From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Fri, 27 Dec 2024 11:56:17 +0000
Message-ID: <363992.r2523997020@nixpkgs.nixlore.dev>
In-Reply-To: <363992@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#pullrequestreview-2523997020
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We’ve had repeated problems in the past with under‐resourced browser forks failing to protect NixOS users from vulnerabilities. When concerns about how readily Zen’s release process can keep up with upstream security fixes were raised in the previous PR, the response was that they have been doing a good job so far. That may have been true at the time, but Zen ended up shipping a known‐vulnerable version for **12 days**. Compare that to the rule of thumb set by Firefox/`buildMozillaMach` maintainer @mweinelt, that downstream forks should ship upstream security fixes within 72 hours at most and preferably 48, and I think you’ll see that this is a significant issue that merely releasing a new version almost two weeks later does not address. They knew their current version was vulnerable but put out no warning or advisory about rolling back to it and do not seem to have been in any hurry to make a release addressing it. That’s just irresponsible for a browser intended for wide public use.

Given this major security failure, our default position should be to not ship this browser. We currently have no reason to expect they will reliably ship timely updates in the future. It’s entirely likely that they run into issues with another Firefox update and quietly roll back again, causing a routine Nixpkgs package update to expose users to security issues. Given their separate version scheme, it’s possible nobody would even notice that it happened and we would fail to respond appropriately. Of course, it’s a project in the alpha stages and their release engineering and security practices may not yet be equipped to keep up with Mozilla, but that’s a good reason for us to not expose users to this risk, and they haven’t clearly communicated that people can’t expect Zen to be secure – in fact, until a recent redesign, [their website claimed](https://web.archive.org/web/20241126174714/https://zen-browser.app/) that it’s “Always up to date”, that “Zen Browser is built on top of Firefox, ensuring it always stays up to date with the latest features, security patches, and performance improvements”, and that they have “Automated Releases to ensure security”. Clearly, there’s a gap between marketing and reality here.

For it to be acceptable for us to ship another Firefox fork that imposes burden on the security team, their development and release processes would have to mature substantially. That might mean a stable release accompanied by an explicit commitment to more reliable security updates than previously, or a postmortem about how they ended up rolling back to a vulnerable version for this long without any advisory, but given their handling of this situation I don’t think we can commit to shipping this package at present. I think the responsible thing is to impose a moratorium and maintain packages out of tree until there’s a clear signal that we can expect things to be different going forward; a stable release by itself doesn’t mean that much unless it is accompanied by an explicit change in priorities around security.

Some other secondary concerns I have with the current state of this PR:

* This is substantially based on the work in https://github.com/NixOS/nixpkgs/pull/347222, but the commit metadata contains no credit to @matthewpi. Either the Git commit author should be restored or a `Co-authored-by:` trailer should be added to give appropriate credit and avoid a licence violation.

* This duplicates code from `buildMozillaMach`, some of it incorrect as a result (e.g. the LTO stuff looks wrong). It would be best for us to apply their patchset on top of the pristine Firefox source ourselves and then use the standard `buildMozillaMach` rather than relying on their own build tool.

* The LLVM closure stuff should of course be addressed.

However, I want to be clear that I think the upstream security posture is the overriding concern here and that solving these secondary issues alone would not be sufficient to merge this PR.
