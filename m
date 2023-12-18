From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: use utf8cpp from nixpkgs
Date: Mon, 18 Dec 2023 20:39:16 +0000
Message-ID: <274346.c1861582817@nixpkgs.nixlore.dev>
In-Reply-To: <274346@nixpkgs.nixlore.dev>
References: <274346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274346#issuecomment-1861582817
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why the optional -> optionals change?

So this may be a bit of cargo-culting going on, but typically you end up with adding a combination of singletons and lists and it’s just too easy to get them mixed where you end up accidentally adding a nested list if you do `[ “foo” ] ++ optional true [ “bar” ]` especially as requirements change over time where at first you’re only adding a single conditional but that then becomes 2 and now you need to change both optional to optionals as wrap it in square brackets.

It’s just cleaner to be consistent and always use `optionals' and passing a list IMHO, but I can totally appreciate the “this is unnecessary churn especially considering we do not have a formal policy on this” so it doesn’t belong here.
