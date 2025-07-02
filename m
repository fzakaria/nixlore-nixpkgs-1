From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.*: replace version checks
Date: Wed, 02 Jul 2025 18:46:06 +0000
Message-ID: <421842.r2980245197@nixpkgs.nixlore.dev>
In-Reply-To: <421842@nixpkgs.nixlore.dev>
References: <421842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421842#pullrequestreview-2980245197
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM. Something to think about though, is that this way the version check is an optional one. Contributors need to remember to run the tests manually (this was true before also with `loadCheck` but that one cannot easily get done as part of the build I don't think).

Again, sorry for breaking your PRs, I was just working off of what was already there in the tree, and those all used the same "we bump our version every time there's a new nushell" pattern, so I couldn't predict that this was going to happen.

I would still prefer if you set `dontVersionCheck = true;` on any packages that might fail in your open PRs and defined a version check like this as an exception, not the rule.

But I defer to other reviewers, because the [ikea effect](https://en.wikipedia.org/wiki/IKEA_effect) might be at play here 😅
