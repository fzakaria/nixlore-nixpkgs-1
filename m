From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] liberfa: 2.0.0 -> 2.0.1
Date: Mon, 15 Apr 2024 20:03:18 +0000
Message-ID: <304351.c2057708029@nixpkgs.nixlore.dev>
In-Reply-To: <304351@nixpkgs.nixlore.dev>
References: <304351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304351#issuecomment-2057708029
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may come across a bit selfish, but I triggered this backport because:

* it is a patch release
* liberfa does [not release often](https://github.com/liberfa/erfa/releases), so not backporting implies to leave the stable distribution without the patches for potentially a long time
* liberfa 2.0.1 includes useful (at least for me) numerical fixes (from SOFA), which reduce floating point rounding error. From the [readme](https://github.com/liberfa/erfa/blob/v2.0.1/README.rst):
  >  ERFA 2.0.1 and SOFA "20231011"
  > Only small bug fixes in the SOFA release. The only differences between ERFA 2.0.1 and SOFA "20231011" remain the added eraVersion, eraSofaVersion, and leap second functions noted above.

  The [changes](http://www.iausofa.org/2023_1011_C/sofa/changes.lis) mentioned in the SOFA release:
  > STARPV, PVSTAR Code changes to make better use of machine precision

I have an application where an expected result is near 0.0099959782322513041 but the old liberfa (v2.0.0) gives 0.00999597328896. The error is 4.943291304071451e-09 while something below 1e-13 should be possible. The result with liberfa v2.0.1 is within the bounds, because it fixes some of the internal floating-point arithmetic.
