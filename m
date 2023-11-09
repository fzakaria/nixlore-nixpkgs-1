From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make `setBuildTargets` work in more cases
Date: Thu, 09 Nov 2023 01:00:45 +0000
Message-ID: <265925.c1802999622@nixpkgs.nixlore.dev>
In-Reply-To: <265925@nixpkgs.nixlore.dev>
References: <265925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265925#issuecomment-1802999622
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it can't work with setBuildTarget, we have no way of knowing what tests are relevant to run, and given the way cabal does this, the build will fail unless all are compiled. There is only one instance where it would make sense to leave checks on with setBuildTargets, and it is when the target list happens to include all test suites.

Could you explain this is more detail?

For instance, here are a couple questions I have around the target disabling feature:

- If you have a cabal file with two test components, and you pass one of them to `setBuildTarget` (from `master`, not this PR), then will the build fail?  It sounds like you're suggesting that the build would fail.
- Imagine you have a cabal file with one executable, one library component, and the executable depends on the library.  If you only pass the executable to `setBuildTarget` (from `master`, not this PR), will the build fail?  Is Cabal smart enough to know that the library also needs to be built because it is a dependency?
- Why do you also throw on `justStaticExecutables` in this PR?  This doesn't seem to me to be related to selecting targets.
