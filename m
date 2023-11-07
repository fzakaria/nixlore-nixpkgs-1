From: "Fresheyeball" <Fresheyeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make `setBuildTargets` work in more cases
Date: Tue, 07 Nov 2023 16:40:01 +0000
Message-ID: <265925.c1799144724@nixpkgs.nixlore.dev>
In-Reply-To: <265925@nixpkgs.nixlore.dev>
References: <265925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265925#issuecomment-1799144724
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann OK, so if you think this through, it _can't_ work with `setBuildTarget,` we have no way of knowing what tests are relevant to run, and given the way cabal does this, the build will fail unless `all` are compiled. There is only one instance where it would make sense to leave checks on with `setBuildTargets,` and it is when the target list happens to include all test suites.

The reason I wrote `setBuildTarget` is because there isn't a way without it to get a fast static binary for `nix build` in my flake, and I want/need tests to be `checks` in the flake (some tests require an integration environment).

Given that in most use cases, `dontCheck` is what we want, I am comfortable with users explicitly calling `doCheck` for that rare instance.
