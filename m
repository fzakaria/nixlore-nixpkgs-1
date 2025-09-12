From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: allow duplicated dependencies
Date: Fri, 12 Sep 2025 18:23:35 +0000
Message-ID: <387337.c3286401371@nixpkgs.nixlore.dev>
In-Reply-To: <387337@nixpkgs.nixlore.dev>
References: <387337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387337#issuecomment-3286401371
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's your opinion on versioning `fetchCargoVendor` similarly to https://github.com/NixOS/nixpkgs/pull/422975 ?

The main advantage of it would be that we can make more frequent changes to the fetcher, because it will only affect packages that opt into an update, rather than (pretty much) all rust packages.

For example let's suppose all packages have `cargoHashVersion = 1` set, their `cargoHash` should never change due to changes in `fetchCargoVendor`. Then we have the issue of packages not building with duplicate versions of the same crate, we could make a quick hotfix for it which affects `cargoHashVersion = 2` or greater. People who had this issue will be happy that they can use a fix in a reasonable time. If the implementation contained other bugs, or there's still room for improvement, it's not a big deal: just fix it in `cargoHashVersion = 3` and so on.

The downside is adding extra complexity and maintenance burden.
