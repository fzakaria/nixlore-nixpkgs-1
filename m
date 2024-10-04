From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gup: 0.9.1 -> 0.9.2
Date: Fri, 04 Oct 2024 22:04:25 +0000
Message-ID: <336413.c2394728228@nixpkgs.nixlore.dev>
In-Reply-To: <336413@nixpkgs.nixlore.dev>
References: <336413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336413#issuecomment-2394728228
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @SuperSandro2000 

> Why is pylint run ad an linter even?! Please remove that, we don't really care if any lint fails.

It's not linting the source code as you'd typically use it, it's checking that [the custom build process](https://github.com/timbertson/gup/blob/3ce059fdbd6cc3da2cbcb476da4ae61a6fb32153/python/build/combine_modules.py) didn't introduce any obvious errors when merging multiple python modules into one file, like undefined functions or naming clashes. It used to use pychecker, but that is now unmaintained.
