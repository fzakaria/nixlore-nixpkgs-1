From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.reflex: disable flaky test
Date: Wed, 09 Jul 2025 02:47:31 +0000
Message-ID: <423001.c3050928191@nixpkgs.nixlore.dev>
In-Reply-To: <423001@nixpkgs.nixlore.dev>
References: <423001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423001#issuecomment-3050928191
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm honestly puzzled now. The request started out as "can this be reported upstream?" which is generaally a nice-to-have (and which I'm generally happy to do). But this is resisting characterization and if I can't file a useful bug I won't. And the new version has changed significantly enough that filing a bug is likely moot.

Now it's an argument about what comment should go with disabling a single test and it appears to be blocking the merge. 

The package maintainer has approved the PR as is.

This package has 3-4 small downstream apps, and the flaky test is fairly minor (generate an update running in the background, write to disk, then compare the result with a hardcoded object). It could be a race condition, a timeout, a timestamp, or needing a writeable directory.

This came up as a side-effect of running nixpkgs-review for `chart-studio` (a fairly significant package) which in turn is needed for `ibis-framework`. If I can get clean reviews on these, we can finally merge the `duckdb` update. (`gpytorch` has thrown a late wrench in the works, but I think I have identified the major issue and will file a bug here.)

Have we perhaps gone down a rabbit-hole?
