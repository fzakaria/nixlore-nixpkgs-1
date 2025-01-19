From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.flaxlib: fix build
Date: Sun, 19 Jan 2025 10:17:53 +0000
Message-ID: <373159.r2560967840@nixpkgs.nixlore.dev>
In-Reply-To: <373159@nixpkgs.nixlore.dev>
References: <373159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373159#pullrequestreview-2560967840
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am sorry, but this patch does not really make sense.
The error is
```
  error: the configured Python interpreter version (3.13) is newer than PyO3's maximum supported version (3.12)
  = help: please check if an updated version of PyO3 is available. Current version: 0.21.2
  = help: set PYO3_USE_ABI3_FORWARD_COMPATIBILITY=1 to suppress this check and build anyway using the stable ABI
```
Hence, this means that our current PyO3 library does not support python 3.13. We should simply disable `flaxlib` for python 3.13 (or update PyO3, but this might need to target `staging`).
