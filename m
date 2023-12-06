From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] geos: 3.11.2 -> 3.12.1
Date: Wed, 06 Dec 2023 08:18:10 +0000
Message-ID: <268130.c1842395893@nixpkgs.nixlore.dev>
In-Reply-To: <268130@nixpkgs.nixlore.dev>
References: <268130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268130#issuecomment-1842395893
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Errors in `pygeos` are mostly related to this change in the changelog of `geos`:

~~~
  - CoverageUnion now requires valid inputs to produce valid outputs
    and may return invalid outputs silently when fed invalid inputs.
~~~

`pygeos` expects in the tests that invalid inputs result in an exception. After the change invalid outputs are given rather than an exception is raised.

But there are other errors as well:

~~~
       > FAILED pygeos/tests/test_constructive.py::test_oriented_envelope[geometry0-expected0] - assert False
       > FAILED pygeos/tests/test_constructive.py::test_oriented_envelope[geometry2-expected2] - assert False
       > FAILED pygeos/tests/test_constructive.py::test_minimum_rotated_rectangle[geometry0-expected0] - assert False
       > FAILED pygeos/tests/test_constructive.py::test_minimum_rotated_rectangle[geometry2-expected2] - assert False
       > FAILED pygeos/tests/test_io.py::test_to_wkt_multipoint_with_point_empty - AssertionError: assert 'MULTIPOINT (EMPTY, (2 3))' == 'MULTIPOINT (EMPTY, 2...
~~~

which are starting to look like ones that are not worth patching in `nixpkgs`. And a pull request to `pygeos` is not a good option as upstream has continued development in `shapely` and `pygeos` is nearing archive status.

I am wondering if this is the point at which either
1. `pygeos`is deprecated
2. The offending tests are just skipped with `skipif` and `GEOS` version condition

Feedback appreciated...

Rough patch for `pygeos` without actually determining why some tests fail is here: <https://github.com/pygeos/pygeos/compare/master...nialov:pygeos:fix-tests-for-geos-3.12.1>
