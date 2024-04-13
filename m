From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotosocial: 0.14.2 -> 0.15.0
Date: Sat, 13 Apr 2024 11:19:14 +0000
Message-ID: <303321.c2053617324@nixpkgs.nixlore.dev>
In-Reply-To: <303321@nixpkgs.nixlore.dev>
References: <303321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303321#issuecomment-2053617324
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu I saw this `database is locked` test failure sporadically as well on early 0.14 versions, but could only get it to reproduce via ofborg runs (never on my local x86 linux machine). I'm not familiar with how ofborg is setup to know if there's any configuration that would lead to more likely failures.

Looks like something might be accidentally holding the lock to the sqlite database beyond the timeout, that's causing the build failure. By default, the gotosocial test suite runs with an in-memory sqlite database, so there must be some additional concurrency issues happening here during this test to cause the issue.

There was some recent work in https://github.com/superseriousbusiness/gotosocial/issues/2774 to fix some "database is locked" bugs happening with a live instance, but not sure if this is related.
