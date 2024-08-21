From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour_7: fix build with Python 3.12
Date: Wed, 21 Aug 2024 14:20:51 +0000
Message-ID: <336093.c2302174903@nixpkgs.nixlore.dev>
In-Reply-To: <336093@nixpkgs.nixlore.dev>
References: <336093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336093#issuecomment-2302174903
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, that seems reasonable to me. If Ardour releases are buggy enough for long enough that the plan is to ship multiple major versions long‐term, I would suggest deduplicating the expressions into one file with `versionAtLeast`/`versionOlder` conditionals to make them easier to maintain, as a substantial portion of the expressions are shared. That will help avoid drift and keep both of them building (although in this case the backport would still have been required). (Feel free to tag me for review if you do that, but no pressure if you don’t have the time or inclination!)
