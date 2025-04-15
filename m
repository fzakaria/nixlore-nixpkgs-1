From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry_3: init at 3.8.7
Date: Tue, 15 Apr 2025 07:15:41 +0000
Message-ID: <398534.c2804063743@nixpkgs.nixlore.dev>
In-Reply-To: <398534@nixpkgs.nixlore.dev>
References: <398534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398534#issuecomment-2804063743
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The yarn-berry-fetcher which I've been working on can reliably build a cache matching the hashes in the lockfile, erroring out if anything is not reproducible exactly to the content-addressed description in the lockfile (different from using yarn, which might silently generate different result).

But that still means for a yarn 3 lockfile it'll generate a yarn 3 cache in the fixed-output-derivation, and you'll need to run yarn 3 inside the normal/non-fixed-output derivation to produce a usable node_modules from the cache.
