From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] pkgs/top-level/release-outpaths-parallel.nix 5x faster eval checks
Date: Mon, 04 Dec 2023 20:37:13 +0000
Message-ID: <269403.c1839435980@nixpkgs.nixlore.dev>
In-Reply-To: <269403@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403#issuecomment-1839435980
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> implementation details such as if this uses nix-eval-jobs or not

Hey after thinking about this in more detail, I think it would be fine to use `nix-eval-jobs` for this as long as we retain a pure-Nix version and test (i.e. test the tests) that they produce the same result.

So if you folks can produce the same results faster using C++ code and cppnix `.so`s, we should use that, as long as we don't delete the interpreted version.
