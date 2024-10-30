From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfp: fix build
Date: Wed, 30 Oct 2024 12:03:22 +0000
Message-ID: <352340.r2404626716@nixpkgs.nixlore.dev>
In-Reply-To: <352340@nixpkgs.nixlore.dev>
References: <352340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352340#pullrequestreview-2404626716
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

To ease review I think you could be a bit more descriptive than just "fix build" and a link to a log in cache:
> ModuleNotFoundError: No module named 'distutils'
CMake Error at python/scikit-build-cmake/FindPythonExtensions.cmake:304 (list):
  list GET given empty list
Call Stack (most recent call first):
  python/CMakeLists.txt:7 (include)

Then you point to LLNL/zfp#217 for your "backport" patch `./pr-217.patch` (shoudn't upstream patches be fetched?) only to see:

- it really is only a partial patch for `python/scikit-build-cmake/FindPythonExtensions.cmake` only
- PR 217 is already in the current version `1.0.1`
- so no backport at all but a partial revert of LLNL/zfp#220

That's misleading for sure ;)

I think you should look into PR 220 a bit more why they undid the changes in `python/scikit-build-cmake/FindPythonExtensions.cmake`. For example they seem to add `python -m pip install setuptools` in some workflows..
