From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vue-language-server: init at 2.0.21
Date: Wed, 12 Jun 2024 07:38:35 +0000
Message-ID: <319134.c2162319765@nixpkgs.nixlore.dev>
In-Reply-To: <319134@nixpkgs.nixlore.dev>
References: <319134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319134#issuecomment-2162319765
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Should I move this into a 'standalone package' build with [buildNpmPackage](https://nixos.org/manual/nixpkgs/stable/#javascript-buildNpmPackage) or not? This would differ from the other nodePackages, is that fine?
2. I think the packages that are failing to build fail because the [generate.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/generate.sh) script for nodePackages updates the package.lock file. This effectively updates all nodePackages, resulting in broken packages that depend on those. How do we deal with something like that in nixpkgs?
3. The question from my note above is still open: This package should replace @volar/vue-language-server. How do we deal with deprecations in nixpkgs? Should I remove @volar/vue-language-server in another PR?
