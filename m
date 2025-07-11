From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] discord: update all
Date: Fri, 11 Jul 2025 19:22:24 +0000
Message-ID: <424354.c3063490585@nixpkgs.nixlore.dev>
In-Reply-To: <424354@nixpkgs.nixlore.dev>
References: <424354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424354#issuecomment-3063490585
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you please not merge pull requests updating a single discord package when there are others open and it is also outdated, and explicitly not when there is one open updating them all, as that causes unnecessary merge conflicts? Also, please add backport labels to them when you merge them.

I don't think it will scale to tell every committer about all of that. How about:
- You disable auto-updates, if you don't want them (https://wiki.nixos.org/wiki/Nixpkgs/Update_Scripts at the bottom) or
- Write an update-script that will cause all these to be updated together.

Additionally: Link to the auto-generated PRs in *this* PR, so that they become visible (for example in #421850, I can't tell **at all** that there is another one superseding this). Ideally with `Closes #xxxx`, because that will close those PRs automatically when the replacement is merged.

The "please backport" I don't know about, yet. I'd like to have better infrastructure for that, for example see #404408 - but we don't have that, yet. Also, I think, an update script can't cause labels to be set automatically... this would be kinda cool.

re merge conflicts: I think I mentioned this once already, this can also be solved differently: The file could be re-organized, so that the respective lines for each package are not next to other packages - thus not causing merge conflicts on every merge.

The quick&dirty solution without any of that: Just comment on auto-generated PRs that you don't want them to be merged.

TLDR: When there are auto-generated PRs which pass all tests and CI and have not been reacted to within a week, I **will** merge them. I can't keep all this information about which packages are OK to merge and which are not in my head, sorry.
