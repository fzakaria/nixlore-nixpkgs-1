From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix reproducibility issues
Date: Wed, 02 Apr 2025 12:03:36 +0000
Message-ID: <393724.c2772346637@nixpkgs.nixlore.dev>
In-Reply-To: <393724@nixpkgs.nixlore.dev>
References: <393724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393724#issuecomment-2772346637
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can pass a value to configure, but it's not super obvious what the 'conservative' value is. It is used in [`include/jemalloc/internal/rtree.h`](https://github.com/jemalloc/jemalloc/blob/dev/include/jemalloc/internal/rtree.h)

OK, looks like 'higher is safer', but we can do better and specify the actual bits for the `hostPlatform`. 

`nix-hash /nix/store/5dzlcbqfq2bnn7llkl3bn7d0xrw1yj8l-jemalloc-5.3.0 9138bb5ad4a058332a7b7c8e8102f7ed` on two independent machines - @Ma27 if you have a chance it'd be great if you could see if this produces the same result consistently for you as well
