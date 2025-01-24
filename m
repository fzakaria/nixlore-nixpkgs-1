From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: emphasize trade-off between versionCheckHook and testers.testVersion
Date: Fri, 24 Jan 2025 21:06:19 +0000
Message-ID: <344321.r2573542434@nixpkgs.nixlore.dev>
In-Reply-To: <344321@nixpkgs.nixlore.dev>
References: <344321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344321#pullrequestreview-2573542434
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is a much better way to position both of these options. While `versionCheckHook` is in theory a safer solution, as we've had some time to let it simmer, I've personally noticed a couple things:

1) This is *incredibly* painful for longer builds ~~like most Rust packages~~, both when making changes to Nixpkgs and as a user overriding packages. Waiting for one to complete, only for the whole thing to be thrown away because upstream may have forgotten to bump a version or you're using a development revision isn't very fun

2) Explaining and sometimes using the API isn't great. `testVersion` is quite comfortable with it using `meta.mainProgram`, while `versionCheckHook` requires you to not only duplicate that program name, but also provide it's full path. Of course `versionCheckHook` is also nice in that you don't need to rely on broken recursion or `finalAttrs.finalPackage` -- plus it's a bit better at detecting the actual version -- but this still a trade-off either way at the end of the day

Considering that these serve the same exact purpose and should always be run prior to any merge, it's hard to say one is better for even most cases. The wording here is a lot better

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
