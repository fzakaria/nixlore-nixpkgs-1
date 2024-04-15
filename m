From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] use botan3 in more places
Date: Mon, 15 Apr 2024 19:14:36 +0000
Message-ID: <298670.c2057627317@nixpkgs.nixlore.dev>
In-Reply-To: <298670@nixpkgs.nixlore.dev>
References: <298670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298670#issuecomment-2057627317
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The missing type and symbol should exist, but they’re defined in `CommonCrypto/CommonCryptoError.h`. The version of `CommonCrypto/CommonRandom.h` in the 10.12 SDK does not include that header automatically, but newer versions do (starting in 10.14 as far as I can tell). Assuming botan3 otherwise builds with the 10.12 SDK, it should be possible to patch `src/lib/rng/system_rng/system_rng.cpp` to include the required header.
