From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.rlax: fix build
Date: Tue, 09 Jan 2024 10:06:16 +0000
Message-ID: <275438.c1882769180@nixpkgs.nixlore.dev>
In-Reply-To: <275438@nixpkgs.nixlore.dev>
References: <275438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275438#issuecomment-1882769180
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage , great thanks for this PR. I see plotnine, bsuite and r-lax failing after all geospatial packages updates. I agree with all points raised by @samuela .

Yes, I think that `bsuite` and `rlax` are only broken because of theuir dependency `plotnine` being itself broken.
I tried to have a look at the latter. Most of the tests pass (so no hard crash or similar error), but I was not able to understand why those tests were failing.
They are not failing when I run them on a non-Nix environment (using a venv).
Most of them consist in comparing generated images of plots to expected ones. Not really easy to debug as I can't see the generated results in the build environment.
