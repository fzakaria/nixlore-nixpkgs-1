From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.filecheck: 0.0.24 -> 1.0.1
Date: Fri, 13 Jun 2025 16:07:18 +0000
Message-ID: <391568.c2970851635@nixpkgs.nixlore.dev>
In-Reply-To: <391568@nixpkgs.nixlore.dev>
References: <391568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391568#issuecomment-2970851635
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jopejoe1 Can you point me at how I can get the right hash for the build script? I was under the assumption that the build would fail with a wrong hash (and then print the expected value), but CI appears to succeed, even with a blank hash. What is the expected way of obtaining such a hash?

1. Check out the PR's branch
2. Since this is quite old, rebase atop master before building.
3. `nix-build -A python313Packages.filecheck`
4. The build will fail and print out the source package's hash. Copy and paste this into your derivation.
