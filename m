From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Mon, 16 Dec 2024 08:39:09 +0000
Message-ID: <303849.c2544932033@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2544932033
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to latest master to resolve a merge conflict.

Eval worked locally before, but now has an infinite recursion. Note that this comes up with the test-suite introduced in the 4th commit, so before any functional changes made by this PR. This happened more than once in the last couple of months now, so the tests here also seem to uncover other problems that we're not even aware of, yet.

Will try to find out what happened there later.

Edit: It's this line that is triggering the infinite recursion: `assert isIdempotent "pkgsLLVM";`. So related to pkgsLLVM.
