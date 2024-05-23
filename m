From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: 1.14.3 -> 1.14.4.3
Date: Thu, 23 May 2024 08:21:50 +0000
Message-ID: <309595.r2073203057@nixpkgs.nixlore.dev>
In-Reply-To: <309595@nixpkgs.nixlore.dev>
References: <309595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309595#pullrequestreview-2073203057
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you @markuskowa for putting up this PR for review.

Please find attached a few suggestions for general improvement.
I've summarised a few additional points below where I wasn't able to comment on the code directly:

* Updating this package provides an opportunity to move it to `pkgs/by-name/hd/hdf5/package.nix`
* ` ++ lib.optionals mpiSupport [ "-DHDF5_ENABLE_PARALLEL=ON" ]`
  could be simplifed to ` ++ lib.optional mpiSupport "-DHDF5_ENABLE_PARALLEL=ON"`
* `with lib;` should probably be removed from `meta` (see #208242)
