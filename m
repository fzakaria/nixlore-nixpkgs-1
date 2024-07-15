From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README: Adjust version digit requirement from must to should
Date: Mon, 15 Jul 2024 01:41:16 +0000
Message-ID: <327160.c2227578657@nixpkgs.nixlore.dev>
In-Reply-To: <327160@nixpkgs.nixlore.dev>
References: <327160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327160#issuecomment-2227578657
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One massive example: nixpkgs-update / r-ryantm does a version comparison between old and new, if the version isn't increasing it won't send a PR.

For packages where the version could reasonably not start with a digit (i.e. pass the "should" bar), neither script would work anyway, right?

> And the noncompliant packages should be fixed.

I agree wholeheartedly with this. Out of curiosity (since it's not like I'll be able to review it), is there a PR to fix this issue treewide?

> Finally, there's no upside that I can see here; if we allow letters and so on, all we get in return is more confusing versioning for end users that have little idea if they are on a recent version or not.

Not really. See https://github.com/NixOS/nixpkgs/pull/311463/files#diff-9142932a559ca73958acafa0a6aac853e9347800d10bf95db3e63b9c8e4b6434R15, one of the reasons I opened this PR. They don't use semantic versioning; instead, the version is `<Month Abbreviation><Year>_<ProjectName>_<Year><Month Number, two digits>`. This is the versioning that its dependency expects, so I have to manually strip the `0-` from `finalAttrs.version`. The versioning is perfectly clear: they are on a recent version if the version's date is recent.

"Should," while weaker than "must," is still a high bar to clear. There are very few packages where it makes more sense to not start with a digit. But for those packages, it's nice not to have that hard requirement. `Jun23_CHOCOPhlAnSGB_202307` is just that bit nicer than `0-Jun23_CHOCOPhlAnSGB_202307`.
