From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pulumi: 3.122.0 -> 3.152.0
Date: Sat, 22 Feb 2025 13:16:43 +0000
Message-ID: <382594.r2634794375@nixpkgs.nixlore.dev>
In-Reply-To: <382594@nixpkgs.nixlore.dev>
References: <382594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382594#pullrequestreview-2634794375
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked through the first 10 or so commits and then suddenly there were new packages introduced etc...

This PR seriously needs to be split up in general. 3k lines of code is too much to review - and the PR title also doesn't match anymore. This is not an update... this is rebuilding the whole pulumi package set from scratch.

I suggest you start with a first PR which just adds you as maintainer and does all kinds of modernization, ideally pure refactors - those will already get rid of quite some lines and are easy to review, because you won't have any rebuilds. This could also contain the moves to pkgs/by-name etc.

Then the next step would be everything that is required for the version bump (s).

And then something to improve the infrastructure around the package set, all the helpers etc.

And then one or more PRs to introduce new packages.

Or some other split entirely - but 3k lines is a lot at once.
