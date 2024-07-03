From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Wed, 03 Jul 2024 20:46:34 +0000
Message-ID: <322573.c2207245453@nixpkgs.nixlore.dev>
In-Reply-To: <322573@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#issuecomment-2207245453
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yeah that's a lot of gb. i did find the miniflare thing while trying to get it to compile but hadn't found the issue with `wrangler dev` and `workerd`. i'm not entirely sure how to solve that, i'm guessing we would need to package it and then bring it into this package?

I don't know how to do this - I did spend a few minutes looking at `workerd` but it's v complex. It's all based on Bazel which has its own ideas about dependencies and setting up build tools etc - there has been work on making nix and Bazel play nice together, but taking a complex project like `workerd` and changing its build from vanilla Bazel to some nixified Bazel looks quite non trivial and I guess there are reasons it has not been done before.

That said, having a nixified build of `workerd` is something to be aimed for.

What's unclear to me is how the wrangler build within the previous `node-packages` file does not seem to suffer from this - somehow, it must be able to run a version of `workerd` but it doesn't seem to be built by nix...

In other news, I did a simple check on the 1.3G of files in the derivation - seems there is some quite long tail of packages with the largest one being about 120M; also, there seems to be a lot of duplication of node packages with many packages being present multiple times with different versions.
