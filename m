From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Mon, 16 Sep 2024 20:03:11 +0000
Message-ID: <336824.rc1761806407@nixpkgs.nixlore.dev>
In-Reply-To: <336824.rc1761208018@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.rc1761208018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1761806407
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix

> I'm not sure I agree with this. There are lots of commonly used (library-like) things that maintain multiple major versions and still default to latest (`llvm`, `cudaPackages`, `openssl`, etc).

Yes, however those are more stable (rarely have breaking changes and don't update very often) packages, I'd honestly encourage people to stick to a given major for Avalonia because I don't see a case where anyone would want automatic major rollover. I'd consider it an inconvenience myself if I had to refactor a bunch of packages to use a fixed-version avalonia because a new major came out and broke a lot of packages as it brings no benefits in my opinion.

> I also hope we wouldn't inadvertently break anything (at least inside nixpkgs) because it would be caught in review and the upgrader could put some thought into pinning the dependent packages.

The issue is that not all breaking changes are API-related, some can be behavioral and thus not detected by `nixpkgs-review` and tests (unless if the app implements tests for every control it uses in the way that it uses it, which is rare if not impossible in practice).
