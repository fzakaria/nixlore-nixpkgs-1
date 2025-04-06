From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 4.0.5 -> 4.0.7
Date: Sun, 06 Apr 2025 19:50:12 +0000
Message-ID: <394681.c2781611015@nixpkgs.nixlore.dev>
In-Reply-To: <394681@nixpkgs.nixlore.dev>
References: <394681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394681#issuecomment-2781611015
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@usertam python-mapnik's testing seems to be a bit odd: https://github.com/mapnik/python-mapnik/issues/255.
Furthermore, the failing test `"test_pycairo_svg_surface1"` is already ignored for Darwin builds.
I'm not sure how reliable these tests are. 

The regression likely occurred in mapnik 4.0.6 https://github.com/mapnik/mapnik/blob/v4.0.6/CHANGELOG.md#mapnik-406, due to the changes related to pycairo.
That having been said, the python-mapnik repository declared version 4.0.3-beta [in November 2024](https://github.com/mapnik/python-mapnik/commit/10315a6d898ed341f5df5975395f3dc67814ebf6), but the current nixpkgs version is dated to early 2024, so perhaps simply bumping the package will do some good.

I'll take a swing at it.

Diff: https://github.com/mapnik/python-mapnik/compare/5ab32f0..10315a6

UPDATE: Module is building successfully, but I'm missing pycairo support. The diff shows that pycairo is somehow auto-detected instead of configured via env var, but providing it in any `(native)BuildInput` does not set it.
I'll take another look tomorrow, but things are looking positive.
