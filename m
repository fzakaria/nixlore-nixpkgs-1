From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: bring back buildPython*.override
Date: Fri, 24 Oct 2025 22:05:01 +0000
Message-ID: <366593.c3445062723@nixpkgs.nixlore.dev>
In-Reply-To: <366593@nixpkgs.nixlore.dev>
References: <366593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366593#issuecomment-3445062723
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected using `nix-instantiate -A pkgsCross.ghcjs.haskell.packages.ghc912.hello` or its negation as appropriate

>  I do not know a specific revision.

`7a4ad371b14f245875a9364947c6ac4ea8384fa1` : this PR's merge commit introduces the issue on master 
`2fed9f37b5a2be02df46b246b95936f05ce6df2d`: parent from `master` - does not have the issue 
`cce0f3f3006853f9182c893df2e3b04a262aece2`: parent from the PR - has the issue 

However, the very first commit of https://github.com/NixOS/nixpkgs/pull/271762, which this PR unblocked, fixes the eval issue again and was merged soon after.

> This change, together with another change only present on staging,

I don't think staging is relevant ?
