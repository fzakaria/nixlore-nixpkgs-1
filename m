From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: fix version in about page
Date: Tue, 03 Jun 2025 20:52:14 +0000
Message-ID: <411803.c2937157503@nixpkgs.nixlore.dev>
In-Reply-To: <411803@nixpkgs.nixlore.dev>
References: <411803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411803#issuecomment-2937157503
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out why all of this happens: initially we build with `${jq}/bin/jq` in `postPatch`, then switched to just using `jq` and putting it in `nativeBuildInputs`.  Even after we switched to `jq`, an output with `${jq}/bin/jq` was used, so it worked for us who built it previously, but not for everyone else (and bumping bruno "invalidated the cache")

In more detail the problem is passing `postPatch` to `npmDeps`, but not passing `nativeBuildInput`, which results in the expected `jq: command not found` error. 
https://github.com/NixOS/nixpkgs/blob/ada12b769e90e13b1d57e5229587a135e5de9fbe/pkgs/build-support/node/build-npm-package/default.nix#L55-L66

Previously this was done, but got reverted because it caused worse problems (https://github.com/NixOS/nixpkgs/pull/395547)

I think the best fix is just using `${jq}/bin/jq` here
