From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Mon, 09 Sep 2024 14:42:24 +0000
Message-ID: <338264.c2338318993@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2338318993
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are concrete reproducibility issues one might run in with the current `bazel vendor`? If it's not only only scoped to the exact output of `vendor_dir` (e.g. fs metadata), how would having a JSON lockfile (or any other text-based format) solve that? cc @malt3 @flurie
> 
> I'd be happy to ask for (and/or implement) such a feature upstream. The code of `bazel vendor` looks fairly comprehensible.

https://github.com/NixOS/nixpkgs/pull/338264/files#diff-fa5754a388f3e805652b7933a034c8aa843cb02a1b7201657764a0b0331cc479R211-R219 and the patch file make up what I found. The patch file is especially interesting, because what happens right now is that Bazel builds a file manifest, but the repo rule does not make this manifest reproducible by default. Instead, it makes the _target_ that eventually gets used elsewhere reproducible by sorting the contents in a genrule. This is, unfortunately, always going to be a bit of a cat-and-mouse game with Bazel, because they make zero guarantees about reproducibility with repo rules.

I'm also not sure that an alternative fetcher is enough on its own, because in some cases repo rules do things like run `go get`, and I'm not convinced we can put together a way to recreate this without just running Bazel. I think @malt3 at one point made a suggestion along the lines of running something to MITM all outgoing requests during a `bazel vendor`/`bazel fetch`, and that's about as close as we can get, but I'm not sure even that is enough, because a lot of those get transformed into Bazel modules. Even if we were to build the fetch manifest, fetch the targets, and serve them locally via a proxy, I'm not sure that would work out of the box for other tools (again, e.g., `go get`).

All of this is to say that this is pretty imperfect, but it is the least worst method we have that isn't a bunch of additional work.
