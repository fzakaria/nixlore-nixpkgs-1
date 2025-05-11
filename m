From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: mkDerivation rec {} -> mkDerivation (finalAttrs: {})
Date: Sun, 11 May 2025 23:10:00 +0000
Message-ID: <404265.c2870270847@nixpkgs.nixlore.dev>
In-Reply-To: <404265@nixpkgs.nixlore.dev>
References: <404265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404265#issuecomment-2870270847
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to evaluate the eval performance/memory usage implications of such treewide refactorings due to the usage of a fix-point. A lot of thought and optimisations have gone into the implementation of `finalAttrs`, but it'd still be prudent to measure. Not sure that this PR is enough to make a noticeable difference, but it still might be a valuable datapoint.
Most likely that's also a question for https://github.com/NixOS/nixpkgs/issues/293452.

Eval job usually prints the comparison of `NIX_SHOW_STATS` in the summary, but that doesn't seem to be the case when there are no rebuilds AFAICT.
