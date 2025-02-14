From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move `lib` to a separate repository
Date: Fri, 14 Feb 2025 09:10:35 +0000
Message-ID: <381862.c2658685852@nixpkgs.nixlore.dev>
In-Reply-To: <381862@nixpkgs.nixlore.dev>
References: <381862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381862#issuecomment-2658685852
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Forking

> My first thought was to sync it immediately with an automated commit, but I guess we should at least run Nixpkgs CI, so we should have PRs. And at that point I think doing a weekly PR that gets automatically merged if CI passes would be best.

The organizational issue around changes can also be solved with a Linux-style forking workflow. This way, `NixOS/nixpkgs-lib` is just a fork, and can trivially run the same CI.
However, this disincentivizes proper componentization, specifically good testing of lib by the lib test suite.
It'd be more appropriate if we used Linux-style forking elsewhere. E.g. `haskell-updates` could have its own repo, but we'd have to figure out the cost/benefit of that then. Might feel like overkill from the perspective of the current situation, but splitting the issue tracker, PR list and notifications may be very valuable not just for lib...
