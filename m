From: "ed9w2in6" <ed9w2in6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor mas package + update from 1.9.0 release -> 2.1.0 release
Date: Tue, 22 Apr 2025 06:30:24 +0000
Message-ID: <400745.c2820203694@nixpkgs.nixlore.dev>
In-Reply-To: <400745@nixpkgs.nixlore.dev>
References: <400745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400745#issuecomment-2820203694
X-GitHub-Login: ed9w2in6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please be aware that at the next release (rev: `v2.2.0`, version `2.2.0`) the build from source logic at `mas-from-src` will cease to work due to outdated swift package: https://github.com/NixOS/nixpkgs/issues/343210

The swift dylib fix up logic in both variant, however, is expected to **continue working**, depending on the project:
https://docs.swift.org/swift-book/documentation/the-swift-programming-language/compatibility/

I still believe this should be merged despite this since:
- once https://github.com/NixOS/nixpkgs/issues/343210 is fixed it should work again with little to no changes
- new logics are optional, and turned off by default, so it will not affect default behaviours

On going discussions:
- https://discourse.nixos.org/t/swift-6-coming-soon/55447
- working swift 6 flakes:
  - 6.0.1 https://github.com/TheNightmanCodeth/swift-bin-fhs
  - 6.0.2 https://github.com/timothyklim/swift-flake
