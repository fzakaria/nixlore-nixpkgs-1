From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua,uiua-unstable: useFetchCargoVendor
Date: Sat, 25 Jan 2025 13:46:20 +0000
Message-ID: <376519.c2613971176@nixpkgs.nixlore.dev>
In-Reply-To: <376519@nixpkgs.nixlore.dev>
References: <376519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376519#issuecomment-2613971176
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could increase it back to the maximum of `mp.cpu_count())`, though do note that I am _NOT_ very experienced with parallelism in general, so there might be a more robust solution than this.

I assume the best way to set this is with a max of `NIX_BUILD_CORES`, and an unbounded minimum. May also be worth investigating the `starmap_async` function, since I'm assuming this is mostly constrained by net I/O.

For what it's worth, I'm by no means a python dev, and I'm not familiar with the `multiprocessing` part of the standard library.
