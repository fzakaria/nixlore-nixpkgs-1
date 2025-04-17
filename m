From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcdio: include all official mirrors
Date: Thu, 17 Apr 2025 20:48:47 +0000
Message-ID: <396510.r2776895001@nixpkgs.nixlore.dev>
In-Reply-To: <396510@nixpkgs.nixlore.dev>
References: <396510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396510#pullrequestreview-2776895001
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`fetchFromGitHub` uses `fetchzip` under the hood, which means the fetcher will make the sources appear by fetching a tarball of some sort, unpack it and then expect the hash provided upfront.

So technically using the `git.savannah.gnu.org` tarball will equal to the same hash. We could also be using the nixpkgs-provided `fetchFromSavannah` fetcher, which uses that same snapshot URL constructed above.

However, I'm against replacing convenient `fetchFromGitHub` / `fetchFromSavannah` fetchers with manually constructed `fetchzip` calls with multiple alternative mirror URLs. It's not helping, both in terms of maintainability and determining the canonical source.

We do already have these sources mirrored, on cache.nixos.org, and they are already stored by their NAR hash, and Nix will automatically fetch from there if present rather than fetching from the URL provided here. If you want to provide your own mirror, you can also copy the corresponding `.narinfo` and `.nar` file to your own binary cache, without changing anything in nixpkgs.

The canonical source for `libcdio` is github, as https://www.gnu.org/software/libcdio/ links to https://github.com/libcdio/libcdio/releases, so `fetchFromGitHub` is appropriate.
