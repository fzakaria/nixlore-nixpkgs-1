From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.prophet
Date: Sat, 13 Jan 2024 17:20:26 +0000
Message-ID: <280751.c1890599063@nixpkgs.nixlore.dev>
In-Reply-To: <280751@nixpkgs.nixlore.dev>
References: <280751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280751#issuecomment-1890599063
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out it's actually an issue with he `cmdstanpy` python package. It looks like the fact that `prophet` uses the new `pyproject = true;` builder made it so that it even if `cmdstanpy` builds without complaining (probably something to do with the legacy builder), trying to include it as a dependency of `prophet` will detect the version error.
I'll try to open a PR, which updates `cmdstanpy` to use the new builder (and I'll relax the dependency constraint too).
