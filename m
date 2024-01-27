From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.scs: relax floating point precision for linux test
Date: Sat, 27 Jan 2024 20:48:14 +0000
Message-ID: <284299.c1913331630@nixpkgs.nixlore.dev>
In-Reply-To: <284299@nixpkgs.nixlore.dev>
References: <284299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284299#issuecomment-1913331630
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good and legitimate to me. Thanks for working on this! ~Why is this a draft?~ Oh I see why.. I think this could be good to go.

after seeing the failures in https://github.com/osqp/osqp-python/issues/121 i thought i'd hold off for a few days and see if anyone responds to the bug reports. the underling implementations of these packages are c/c++/fortran libraries. in the modules scipy seems to be used just to do sparse matrix conversions -- but the tests use it to compare output from the underlying libs. unclear if failures are due to bugs in the unit tests triggered by the update or problems with scipy 1.12
