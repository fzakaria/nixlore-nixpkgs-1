From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] chromium,chromedriver: 135.0.7049.84 -> 135.0.7049.95
Date: Thu, 17 Apr 2025 14:15:28 +0000
Message-ID: <399241.c2813095383@nixpkgs.nixlore.dev>
In-Reply-To: <399241@nixpkgs.nixlore.dev>
References: <399241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399241#issuecomment-2813095383
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: `24.11` and `unstable` have different `zstd` versions (`1.5.6` vs `1.5.7`) and as such the recompressed chromium source FOD is not reproducible on `24.11`. Their hash differs, because of changes (and improvements) in the zstd compression itself, not the underlying tar archive. This is a risk I was well aware and willing to take back when I initially implemented the whole recompress dance.

I thought about this for a bit and eventually decided to make the call to merge this as is with the FOD hash mismatch.
`cache.nixos.org` already has the FOD cached and as such won't cause build issues on hosts that use `cache.nixos.org` nor `hydra.nixos.org` itself.

Given this will be a recurring thing until `24.11` is EOL, I plan to fix this or at least work around this by the time the next `chromium` stable release will become available.

Guess we will see.
