From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: mark as vulnerable
Date: Thu, 15 Aug 2024 18:01:14 +0000
Message-ID: <334638.c2291867321@nixpkgs.nixlore.dev>
In-Reply-To: <334638@nixpkgs.nixlore.dev>
References: <334638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334638#issuecomment-2291867321
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve pushed this with a much more elaborate and nuanced `knownVulnerabilities` text as suggested by @oxzi. Given what I’ve learned about the cryptography code used by libolm since I initially opened this PR and how long these vulnerabilities have been ignored, I feel confident that warnign users and letting them make their own choices is the right thing to do here.

There is one big remaining issue: Thunderbird. Thunderbird grew chat support at some point and added support for Matrix a few years back. That code currently vendors libolm for encryption support. I’ve linked their tracking issue and it will hopefully be addressed soon, given the strength of Mozilla’s security team.

At first, I hoped we could simply patch out Matrix support from the Thunderbird package until then, on the assumption that the vast majority of people use Thunderbird exclusively as an email client. That worked, but unfortunately it turns out that rolling back to a version with Matrix support leaves you without the account data you had previously added. That’s obviously not acceptable, and I don’t have enough knowledge of the Thunderbird code to stub it out in a more sophisticated manner.

I have opted not to mark the Thunderbird packages with `knownVulnerabilities` for now. I don’t feel entirely comfortable with that, and would prefer to make a more principled decision, but my reasoning is twofold:

1. Thunderbird have been tracking their intent to migrate off libolm for longer than the other clients, have some existing work in the pipeline for it, and Mozilla are generally proactive about addressing security issues. We can hopefully expect them to address this issue quickly and obviate the need for any warnings.

2. Thunderbird is, primarily, an email client. Our reverse dependencies of libolm are generally primarily Matrix clients where it makes sense to communicate the state of libolm to the vast majority of users. In contrast, I suspect that only a very small fraction of Thunderbird users use its Matrix support. Warning all Thunderbird users en masse about a vulnerability in a dusty corner of the application that they most likely don’t even know exists will cause a lot of inconvenience and panic for limited gain.

This is not a sustainable solution; If Thunderbird don’t move off libolm quickly, we’ll have to do something, but this was the best resolution I could think of to warn users of Matrix clients without causing widespread chaos. If the issue isn’t addressed in a timely fashion, hopefully we can figure out how to patch Matrix support in a more reliable fashion or something. I’m not entirely happy with this, but it’s the best compromise I can think of at this time.
