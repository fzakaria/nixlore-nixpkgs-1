From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should be `changelog` be a static, non-parameterized link?
Date: Thu, 29 Aug 2024 16:18:13 +0000
Message-ID: <336454.c2318275906@nixpkgs.nixlore.dev>
In-Reply-To: <336454@nixpkgs.nixlore.dev>
References: <336454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336454#issuecomment-2318275906
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To give an example from a package I maintain, https://github.com/jsummers/imageworsener/blob/1.3.5/changelog.txt is a list of changes up to the version we package, so as long as you remember what version you were on previously it should list all the relevant changes. It’s true that GitHub releases make this hard‐to‐impossible to represent and that it’s somewhat hopeless for unstable versions, but I think the `changelog` field was invented precisely for these kinds of in‐repository changelogs.

Of course “so long as you remember what version you were on previously” is doing a lot of heavy lifting here… and if you’re that engaged with a package you can probably already find the appropriate changelog yourself. Hence why I’m really tempted to say that this whole field (same as `downloadPage`) is just historical baggage that is pure busywork for maintainers that nobody benefits from and we should drop it. Maybe if it was templated on a version range, and we had tooling that could diff the versions between system upgrades and present changelogs scoped to the versions being upgraded between, it could have some common utility for users. But I strongly suspect we’ve already spent more time on this issue than users have spent evaluating the `meta.changelog` field in the past while. If anyone can present *any* common place where these URLs are actually surfaced to users I might change my mind about removal.
