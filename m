From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustls-ffi: 0.10.0 -> 0.13.0
Date: Tue, 14 May 2024 07:05:01 +0000
Message-ID: <305391.c2109435696@nixpkgs.nixlore.dev>
In-Reply-To: <305391@nixpkgs.nixlore.dev>
References: <305391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305391#issuecomment-2109435696
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking the time to compare!

> I also found a difference in the Library runpath, but I assume this is related to how NixOS works:

Yup this one is not unexpected in the nixpkgs/NixOS context.

> Overall I think dynamic linking should work fine, I couldn't figure out how to build `curl-rustls` (like which nix-shell command to run) but I'd be happy to give that a try too (I noticed there's `curlWithGnuTls` but no `curlWithRustls`).

At the root of your nixpkgs clone you can run `nix-build -A rustls-ffi.tests.curl` to build it. I did not add `curlWithRustls` just yet as the backend is still marked experimental upstream and it might require some work between upgrades (as seen here :) ).
