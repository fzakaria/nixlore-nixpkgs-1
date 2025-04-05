From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Sat, 05 Apr 2025 17:54:50 +0000
Message-ID: <391950.c2781017324@nixpkgs.nixlore.dev>
In-Reply-To: <391950@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#issuecomment-2781017324
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this should be good now. I tested:
- All `nixosTests.postgresql` on aarch64-linux and x86_64-linux. :heavy_check_mark: 
- Building `postgresql_jit` in all 5 Versions on all 4 main platforms + cross to FreeBSD. :heavy_check_mark: 
- Building `postgresql` in all 5 Versions in pkgsStatic on aarch64-linux and x86_64-linux. :heavy_check_mark: 
- Building `postgresql` in all 5 Versions in pkgsMusl. :x: 

pkgsMusl fails the tests with some diff for EXPLAIN output in the regression tests. This appears to be the case already **before** this PR, I will investigate when that broke, but not in here.
