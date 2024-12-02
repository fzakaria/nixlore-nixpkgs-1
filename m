From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin hardware acceleration crashes after update
Date: Mon, 02 Dec 2024 16:35:17 +0000
Message-ID: <356535.c2512072581@nixpkgs.nixlore.dev>
In-Reply-To: <356535@nixpkgs.nixlore.dev>
References: <356535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356535#issuecomment-2512072581
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tagging @SuperSandro2000 as the maintainer of `intel-compute-runtime`.

> Unfortunately it seems like Intel CPUs prior to Gen 12 have been moved to legacy support in `intel-compute-runtime` according to [their repository](https://github.com/intel/compute-runtime/blob/master/LEGACY_PLATFORMS.md), so it seems like the legacy branch may need to be packaged separately as `intel-compute-runtime-legacy` or something?

Any ideas on how we could remedy this? Having a "-legacy" package seems like a decent solution, but the unfortunate part is the 24.11 update already broke this, and introducing a "-legacy" package means it's a manual fix for anyone running older generations of Intel hardware. If we'd caught this before 24.11, it at least could've been noted in release notes :confused:

I don't think we can combine both legacy and current packages into one derivation to support all hardware either?
