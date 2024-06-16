From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: fix build failure on darwin
Date: Sun, 16 Jun 2024 20:45:56 +0000
Message-ID: <319938.c2171872824@nixpkgs.nixlore.dev>
In-Reply-To: <319938@nixpkgs.nixlore.dev>
References: <319938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319938#issuecomment-2171872824
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you explain why this solution is unsatisfying?

It's not a build failure caused by building on Darwin, but rather a build failure caused by the fact that one of Bruno's NodeJS dependencies determines whether to use `giflib` based on a hard-coded path lookup that will find a Homebrew install of `giflib`, then that NodeJS dependency tries to build using `giflib` and fails because Nix doesn't specify it as an input.

In other words, the problem only occurs if `giflib` happens to have been installed via Homebrew separately by the user (I've never hit the failure) and since Bruno does not need that dependency built with `giflib` anyway, the satisfying solution would be to avoid the build failure without including a dependency just to satisfy a kind of hacky tactic used by a NodeJS build script.

I'm not vehemently opposed to this solution, more just opposed in principal to the solution being to include dependencies that aren't technically needed in order to satisfy a broken build script in an upstream project.
