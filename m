From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tbb_2021: 2021.11.0 -> 2021.13.0; shorten name; move to by-name
Date: Mon, 16 Jun 2025 14:55:33 +0000
Message-ID: <402508.rc2150226328@nixpkgs.nixlore.dev>
In-Reply-To: <402508.patch.2db09bafd33b@nixpkgs.nixlore.dev>
References: <402508@nixpkgs.nixlore.dev> <402508.patch.2db09bafd33b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402508#discussion_r2150226328
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -34,29 +34,12 @@ stdenv.mkDerivation rec {
> [...]
>      })
> -    # Fix Threads::Threads target for static from https://github.com/oneapi-src/oneTBB/pull/1248
> -    # This is a conflict-resolved cherry-pick of the above PR to due to formatting differences.
> -    (fetchpatch {
> -      name = "fix-cmake-threads-threads-target-for-static.patch";
> -      url = "https://patch-diff.githubusercontent.com/raw/uxlfoundation/oneTBB/pull/1248.patch";
> -      hash = "sha256-3WKzxU93vxuy7NgW+ap+ocZz5Q5utZ/pK7+FQExzLLA=";
> -    })

This one it looks like we don't need with this version though:

https://github.com/uxlfoundation/oneTBB/blob/1c4c93fc5398c4a1acb3492c02db4699f3048dea/CMakeLists.txt#L271-L274
