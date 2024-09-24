From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isw: init at 0.3.0
Date: Tue, 24 Sep 2024 16:08:49 +0000
Message-ID: <344212.r2325758061@nixpkgs.nixlore.dev>
In-Reply-To: <344212@nixpkgs.nixlore.dev>
References: <344212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344212#pullrequestreview-2325758061
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This package is not called anywhere, so for example `nix-build -A isw` doesn't work. To fix this, you could put  `isw = callPackage ../tools/misc/isw { };` into `pkgs/top-level/all-packages.nix`.
However for new packages `by-name` is preferred, where you don't need to `callPackage`, please move the nix file into `pkgs/by-name/is/isw/package.nix.

Personally I like this package, I've been looking for a simple and clean TUI stopwatch. For now I've used termdown but I didn't really like it as it didn't show sub-second time.
However as per https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package I'm afraid this project is not mature enough for nixpkgs, it was created 1 week ago, and has 1 stars.
