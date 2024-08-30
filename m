From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Fri, 30 Aug 2024 17:40:46 +0000
Message-ID: <338264.c2322045260@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2322045260
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm now leaning toward upgrading the existing package in place.

I share that sentiment.

> I think a better fetcher might be a preferable solution in the long run […] This has been and continues to be a common pain point for building Bazel packages with nix, and a custom fetcher is probably optimal, but I'm afraid it will be a lot of work, and it is hard to have a good development loop for these gigantic FODs that are difficult or impossible to decompose.

I think a fetcher that is stable over many Bazel versions requires upstream support. Ideally a built in feature like `bazel vendor`, but it outputs a list of fetchurl / http_archive / a JSON lockfile instead of creating a vendor_dir. If we can get something implemented upstream (and add tests upstream) we can expect it to be less brittle.
