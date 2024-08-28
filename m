From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix lints `Arg to lib.optional is a list` `*Flags not a list`
Date: Wed, 28 Aug 2024 15:58:33 +0000
Message-ID: <337743.c2315738592@nixpkgs.nixlore.dev>
In-Reply-To: <337743@nixpkgs.nixlore.dev>
References: <337743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337743#issuecomment-2315738592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we not rebuild 0 here?

probably because some nix variables where turned into bash strings and the type of those changed?

> This is missing some explanation - shouldn't these which add a list with a single element not keep `lib.optional`, but remove the surrounding list?

IMO doesn't really matter in the end. Removing the [] could cause a bigger diff because they are sometimes not on one line.

---

PS: Before anyone gets the idea to make a treewide PR to convert lib.optional to lib.optionals [ ]. Just don't there is no benefit and just noise which will crawl into many open PRs.
