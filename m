From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frei0r: 1.8.0 -> 2.3.1
Date: Wed, 17 Jan 2024 15:49:39 +0000
Message-ID: <277934.c1896090896@nixpkgs.nixlore.dev>
In-Reply-To: <277934@nixpkgs.nixlore.dev>
References: <277934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277934#issuecomment-1896090896
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, building a revision already in master just doesn't work because "nothing to build".

this is expected when trying an unmodified build on master. If you want to try to trigger a rebuild, i do things like, create a branch, add an empty `preBuild = " ";` validate that that will trigger a build using `nix-build`, commit and then try nixpkgs-review.

if you're looking for build failures you can just start here: https://malob.github.io/nix-review-tools-reports/
then select the branch and the more recent runs. the broken builds likely are a result of a merge in from staging-next which updated lots of things, python312 and stricter dependency checking for python modules, gcc13 default for x64 linux -- so there is a bunch of packages that are broken that weren't a few weeks ago.
