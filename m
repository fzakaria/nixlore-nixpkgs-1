From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Tue, 28 Nov 2023 02:39:52 +0000
Message-ID: <269356.r1751687080@nixpkgs.nixlore.dev>
In-Reply-To: <269356@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#pullrequestreview-1751687080
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Having taken a very close look at this, I observe that the difference between `recurseForDerivations` and `recurseForRelease` is that:
- `recurseForDerivations`: Used by `nix-env` to show the list of packages. Used by Hydra (through `release.nix`) to decide which attributes to recurse into for building, defaulting to _false_ if not present. This means packages need to be explicitly added in order to be recursed into and shown to users.
- `recurseForRelease`: Intended to be only used by the new `release-attrpaths-superset.nix`, which defaults to _true_ for attribute sets if not present, therefore mirroring what ofborg would do to check the evaluation. The reason for having this is to explicitly prevent evaluation of code paths that cannot be evaluated (and also not caught using `tryEval`).
  - `recurseForRelease` also existed before this PR, but there's currently no definition of it anymore in master, and only some code that checks for it.


Regarding this PR generally, I think it's really good! There are some minor and some less minor suggestions, but overall I think we should have this
