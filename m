From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua,uiua-unstable: useFetchCargoVendor
Date: Sat, 25 Jan 2025 12:23:16 +0000
Message-ID: <376519.c2613948980@nixpkgs.nixlore.dev>
In-Reply-To: <376519@nixpkgs.nixlore.dev>
References: <376519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376519#issuecomment-2613948980
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's Python code. I don't see why it couldn't be fast. Right now I don't even know that it's doing parallel downloads.
> 
> @TomaSajt WDYT?

There was a PR where I limited the multi-threading to 5 parallel jobs. https://github.com/NixOS/nixpkgs/pull/356539

IIRC, it wasn't strictly required, since the main issue was with concurrently fetching git dependencies. I just wanted to make sure we didn't go overboard with parallelism.

We could increase it back to the maximum of `mp.cpu_count())`, though do note that I am *NOT* very experienced with parallelism in general, so there might be a more robust solution than this.

https://github.com/NixOS/nixpkgs/blob/f406cf5982a775eafb6ba1e9a51d7816cf3831e5/pkgs/build-support/rust/fetch-cargo-vendor-util.py#L156-L161
