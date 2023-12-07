From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] pkgs/top-level/release-outpaths-parallel.nix 5x faster eval checks
Date: Thu, 07 Dec 2023 19:44:58 +0000
Message-ID: <269403.c1845996461@nixpkgs.nixlore.dev>
In-Reply-To: <269403@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403#issuecomment-1845996461
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > implementation details such as if this uses nix-eval-jobs or not
> 
> Hey after thinking about this in more detail, I think it would be fine to use `nix-eval-jobs` for this as long as we retain a pure-Nix version and test (i.e. test the tests) that they produce the same result.
> 
> So if you folks can produce the same results faster using C++ code and cppnix `.so`s, we should use that, as long as we don't delete the interpreted version.

I have on the closer agenda to make the scheduling evaluations smarter and have some benchmarks for nix-eval-jobs as it's part of buildbot-nix. I'll be back with number when it's done.
