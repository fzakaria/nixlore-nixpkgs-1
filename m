From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: pin third party actions
Date: Tue, 28 Nov 2023 19:52:13 +0000
Message-ID: <270552.c1830620052@nixpkgs.nixlore.dev>
In-Reply-To: <270552@nixpkgs.nixlore.dev>
References: <270552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270552#issuecomment-1830620052
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we're going to merge this we may as well pin all of the actions so the dependabot updates are consistent.

@zowoq Whoops, turns out `npx pin-github-action --comment=' {ref}' .github/workflows/*.y*ml` failed, but `for file in .github/workflows/*.y*ml; do npx pin-github-action --comment=' {ref}' "$file" || echo "$file"; done` seems to have processed all of them.

I've manually bumped the version tags to the latest tag with that commit ID. The build won't change (`actions/checkout@v4` had already been moved to `actions/checkout@b4ffde65f46336ab88eb53be808477a3936bae11`, which has also been tagged with `v4.1.1`). By doing this, Dependabot will update the comment to reflect the patch-level tag, rather than keeping the tag the same when it moves. That is, given `actions/checkout@ff… # v4`, Dependabot would update only the hash, not giving any indication whether it was a patch or minor change. But given `actions/checkout@ff… # v4.1.1`, Dependabot will update the major, minor, or patch version appropriately.
