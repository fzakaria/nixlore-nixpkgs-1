From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Wed, 03 Apr 2024 17:28:40 +0000
Message-ID: <293838.c2035183143@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2035183143
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhendric a lot of meta attributes are already computed from other attributes, for the record.

there's several problems with putting this logic outside nixpkgs:
1. no longer testable via CI
2. will need to be re-implemented by everyone that wants this data
3. makes it much more work if anyone wants to change the logic in the future
4. one of the main ways to access this data is via repl, so "just implement it at the other end" means telling every user to handle it themselves
5. putting the logic outside nixpkgs doesn't fix the eval errors, it just ignores them (and most consumers, like nixos-search, will have no way of handling them, since there is no way to catch an abort)

unfortunatly the only viable options i see are:
1. no defaulting logic (would require 1000s of PRs to make the field useful)
2. put the defaulting logic in nixpkgs (requires some effort to not break eval)

maybe it would be better to instruct package maintainers to simply make their `src` eval on all platforms (eg. by adding `or { }`)
