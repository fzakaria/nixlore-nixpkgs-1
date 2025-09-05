From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardened module breaks boot.
Date: Fri, 05 Sep 2025 11:08:13 +0000
Message-ID: <343516.c3257972245@nixpkgs.nixlore.dev>
In-Reply-To: <343516@nixpkgs.nixlore.dev>
References: <343516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343516#issuecomment-3257972245
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those commits were made via pull request, but those don't show up in per-file logs. I know the latest commit was added by a kernel maintainer just to fix eval after removing a bunch of hardened kernel versions.

Unfortunately I would say that nothing has really changed and that the profile has not seen substantive maintenance in a long time. I would suggest reading my replies in [this Discourse thread](https://discourse.nixos.org/t/proposal-to-deprecate-the-hardened-profile/63081) for my latest take on the subject. In principle I still think it would be good for NixOS to offer a mildly-opinionated set of toggles for hardening with clearly expressed trade-offs. 

In practice I think that wouldn't look like the current hardened profile, and so I wouldn't expect meaningful improvements without breaking changes, and so I expect it will most likely stay basically frozen until someone feels like deprecating it. (Indeed, I think that that is *more* likely to happen in the presence of energy to get a better set of hardening toggles, since just changing the existing profile would have compatibility concerns for existing users and a monolithic "harden everything" interface doesn't really make sense to express the relevant trade-offs even if we're allowing for some amount of opinionated bundling.)

Since a better version would look quite different to what we have now, I also think it may make sense to bake a better version as out-of-tree modules first to determine whether there are obvious enough groupings and choices that it makes sense to upstream - NixOS is increasingly unopinionated these days and tends to leave coarse-grained configuration like that to third parties under the rationale that we generally do not have a comparative advantage in being the ones to make those decisions in-tree. I think there is potential for something that makes sense to have in NixOS, but the existing hardened profile shows the relevant failure mode there, so although I support it I think we'd probably apply a fair amount of scrutiny to a replacement.

Sorry for the somewhat disappointing response. I would be interested in mentoring work to get a better hardening story in NixOS, as it's still something I care about, but as you've probably noticed my response time is not always great due to the difficulty of balancing the work I do in the ecosystem. Feel free to let me know your thoughts and if there's a common vision of what this kind of thing should look like I can try to figure out what I can realistically do to help you drive it forward :)
