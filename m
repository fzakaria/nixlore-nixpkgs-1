From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: meilisearch@1.6.0 on x86_64-darwin
Date: Sat, 20 Jan 2024 13:11:38 +0000
Message-ID: <282283.c1902091051@nixpkgs.nixlore.dev>
In-Reply-To: <282283@nixpkgs.nixlore.dev>
References: <282283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282283#issuecomment-1902091051
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that in itself is a perfectly fine fix.
If you want to go a little further, the pattern of inheritting the darwin libraries, is a little bit of an antipattern.
you could just remove everything in all-packages.nix
and then just do something like
(with darwin.apple_sdk_11.0.frameworks; [ Security SystemConfiguration ];)
(inside the default.nix of meilisearch).
if that doesn't make sense or you don't like it, no worries at all.
Thank you for taking the time to make a PR !
