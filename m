From: "gekoke" <gekoke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-allauth: 0.61.1 -> 0.63.0
Date: Sun, 19 May 2024 23:31:43 +0000
Message-ID: <306556.c2119451829@nixpkgs.nixlore.dev>
In-Reply-To: <306556@nixpkgs.nixlore.dev>
References: <306556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306556#issuecomment-2119451829
X-GitHub-Login: gekoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > PR in progress at [iMerica/dj-rest-auth#627](https://github.com/iMerica/dj-rest-auth/pull/627).
> > Will likely close this PR in favor of `django-allauth 0.62.1` if/when that's merged.
> 
> We still need to fetch that patch

```nix
  patches = [
    # https://github.com/iMerica/dj-rest-auth/pull/597
    (fetchpatch {
      name = "disable-email-confirmation-ratelimit-in-tests-to-support-new-allauth.patch";
      url = "https://github.com/iMerica/dj-rest-auth/commit/c8f19e18a93f4959da875f9c5cdd32f7d9363bba.patch";
      hash = "sha256-Y/YBjV+c5Gw1wMR5r/4VnyV/ewUVG0z4pjY/MB4ca9Y=";
    })
    # https://github.com/iMerica/dj-rest-auth/pull/627
    (fetchpatch {
      name = "fix-test-breakages-with-django-allauth-v0.62.1.patch";
      url = "https://patch-diff.githubusercontent.com/raw/iMerica/dj-rest-auth/pull/627.patch";
      sha256 = "sha256-UUSB/wXxWoWjSqUUxQWW0A00LLgEtoOC9He8DQ6lGOg=";
    })
  ];
```

These two patches conflict, as the second was based off a newer revision that already had the first.

What's the best way to proceed? Is it ok to bump that package as well?
