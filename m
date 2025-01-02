From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: Request reviews from changed package maintainers
Date: Thu, 02 Jan 2025 21:05:09 +0000
Message-ID: <366046.c2568376757@nixpkgs.nixlore.dev>
In-Reply-To: <366046@nixpkgs.nixlore.dev>
References: <366046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366046#issuecomment-2568376757
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably revert this pull request until these two issues are addressed.

I don't think we need to revert it. Yes, we might have failing CI jobs, but ultimately we don't lose anything: The only thing that is not happening with those kind of failures is the request for maintainer reviews. Exactly the same outcome as when reverting the whole feature... except for the many cases where it already works right now.

> Exactly, you either need to be a repo collaborator or an org member.

How can it actually happen that a listed maintainer is not an org member? IIUC, maintainers are automatically added to the org, right? That means they probably left the org manually.

But.. I checked the maintainers listed in the `comparisons.zip/maintainers.json` file in the GA run mentioned above: https://github.com/NixOS/nixpkgs/actions/runs/12580696560#artifacts

All of the 6 maintainers appear to be in the NixOS org to me. I don't understand why GH would throw an error here.
