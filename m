From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: recompressed chromium source FOD differs between unstable and release-24.11 because of zstd version mismatch
Date: Tue, 24 Nov 2026 17:35:30 +0000
Message-ID: <407015.c7139421004@nixpkgs.nixlore.dev>
In-Reply-To: <407015@nixpkgs.nixlore.dev>
References: <407015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407015#issuecomment-7139421004
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 2d006fdce97aa25077a99f03d77a89a50487863c (#589630) from a week ago and the bumps of `chromium` and `ungoogled-chromium` that followed, we officially stopped recompressing the tarball with `zstd`.

Funnily enough, this happened to be just in time before `zstd` [released a new version today](https://github.com/meta/zstd/releases/tag/v1.6.0), that would have once again caused hash mismatched between unstable and the yet-to-release 26.11.

I believe this can be closed now.
