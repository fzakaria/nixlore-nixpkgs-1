From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gup: 0.9.1 -> 0.9.2
Date: Sat, 12 Oct 2024 10:14:23 +0000
Message-ID: <336413.c2408509229@nixpkgs.nixlore.dev>
In-Reply-To: <336413@nixpkgs.nixlore.dev>
References: <336413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336413#issuecomment-2408509229
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note also that pylint is invoked with `--errors-only`, it's not going to fail on typical lint warnings.

The issue that needed fixing here was a (possible) use-before-assignment of `xrange` due to some py2/3 compat logic, which has now been removed.
