From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sage
Date: Sun, 21 Jan 2024 14:49:48 +0000
Message-ID: <282383.c1902660815@nixpkgs.nixlore.dev>
In-Reply-To: <282383@nixpkgs.nixlore.dev>
References: <282383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282383#issuecomment-1902660815
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the bug report.

On nixpkgs master (post-#281579, see https://nixpk.gs/pr-tracker.html?pr=281579 for information about channel updates), Sage builds successfully, but Sage tests fail due to a harmless DeprecationWarning coming from a Cython import (`DeprecationWarning: dep_util is Deprecated. Use functions from setuptools instead.`). Therefore, at least for the time being, it is safe to use `sage.override { requireSageTests = false; }` as a workaround.

Since the warnings come from Cython, it is annoying to properly fix this without upgrading Sage. I could patch Sage's `sage/misc/cython.py` to ignore DeprecationWarnings, but I think it is best to just proceed with the Sage 10.2 upgrade I'm working on at the moment.
