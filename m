From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpsl: don't depend on python when we cross compile
Date: Wed, 25 Sep 2024 07:55:41 +0000
Message-ID: <344211.r2327445432@nixpkgs.nixlore.dev>
In-Reply-To: <344211@nixpkgs.nixlore.dev>
References: <344211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344211#pullrequestreview-2327445432
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think it makes sense to artificially restrict functionality that would otherwise work when cross compiling.  There's not any reason to assume that people want this functionality when doing native builds, but not when cross compiling, except when cross compiling to platforms where it shouldn't work.

I think this should be an option (so people can choose when avoid the big dependency, even in native cases), and it should default to only including the Python stuff in cases where that's possible, i.e. not when cross compiling to a platform Python doesn't support cross compiling to.  We can use the list in their configure script.  It might be nice if it was exposed in `python3`'s `passthru`, so that other packages could do the same thing without having to repeat the list.
