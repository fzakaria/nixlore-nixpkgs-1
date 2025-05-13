From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixf-diagnose: init at 0.1.2
Date: Tue, 13 May 2025 08:03:38 +0000
Message-ID: <406649.c2875454618@nixpkgs.nixlore.dev>
In-Reply-To: <406649@nixpkgs.nixlore.dev>
References: <406649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406649#issuecomment-2875454618
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However there are two many cases catched in this repo, is it feasible to enable this progressively?

Yeah, this is something that I still need to figure out. I'm thinking of hardcoding an automatically created list of all known failures and adding them to `excludes` - and then try to make the list smaller over time.

But we can do that later. First, we need to merge this, then wait for a while until it's available in `nixpkgs-unstable`, then update pinned nixpkgs version in `ci/pinned-nixpkgs.json`, so that `nixf-diagnose` is actually available for CI. Only then can we add this to treefmt.
