From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 18:58:35 +0000
Message-ID: <296134.c2040453650@nixpkgs.nixlore.dev>
In-Reply-To: <296134@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#issuecomment-2040453650
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this change is still desired I can fix any review issues and re-open PR, but for now I keep it as a draft.

I'm somewhat against supporting other methods of finding nuget.config, because of how difficult it would be to make it consistent with restore/build/etc, assuming it's not needed to solve a problem.

As for supporting `packageSourceMapping`.  I don't think it's a _bad_ idea, but I think it needs more work.  It would have to allow searching all the sources that could potentially contain the package.  It would also have to follow precedence rules to actually match nuget behaviour:

> When multiple unique patterns match a package ID, the most specific one will be preferred. Package ID patterns always have the highest precedence while the generic * always has the lowest precedence. For package prefix patterns, the longest has precedence.

I'm not sure how much of that is done, but unless there's a clear use for it, it might not be worth the effort.

On the authentication stuff, it seems like there's at least an opportunity to improve the documentation.  You mention `.netrc`.  Is that just being used for curl, or does `nix-prefetch-url` understand it?
