From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cherry-picks check is generally incorrect
Date: Fri, 05 Jul 2024 21:38:43 +0000
Message-ID: <324889.c2211441215@nixpkgs.nixlore.dev>
In-Reply-To: <324889@nixpkgs.nixlore.dev>
References: <324889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324889#issuecomment-2211441215
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> every manual backport is going to fail

Every manual backport is *not* going to fail, and if you took the trouble to look at all the its runs you will see *many* cases of manual backports passing https://github.com/NixOS/nixpkgs/actions/workflows/check-cherry-picks.yml. You will also see plenty of cases where it fails the first time, nudging the author to fix up their references causing it to pass the second or third time.

> Like I said above, the check is fundamentally broken, and should not use git.

Any "semantic diff" tool would have to understand not only nix, but also json, yaml, toml, markdown, xml, bash, and untold other formats we have in our source tree. And remember we're not talking about diffing e.g. json here, we're talking about diffing *diffs* of json. Semantically. And it would still create false positives because backports frequently fundamentally have to have differences between them.

You also seem to have perfected the technique of reporting issues in antagonistic ways, so I don't think I really have anything further to add to this conversation other than: patches welcome.
