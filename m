From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: make getFirstOutput support strings
Date: Sun, 25 May 2025 13:05:23 +0000
Message-ID: <410779.r2866838638@nixpkgs.nixlore.dev>
In-Reply-To: <410779@nixpkgs.nixlore.dev>
References: <410779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410779#pullrequestreview-2866838638
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm open to more input, but based on the provided info, I'd recommend against this for cost/benefit reasons.

The `outputDev` etc variables have been internal to `setup.sh`.
It complicates `getBin`, which I believe should be simple, so that it is easy to understand how an output is found.

We don't *seem* to have needed this, and SDL compat doesn't seem like a good motivating example to me.
The `sdl-compat` program seems to be a relic of the pre-`pkg-config` past. Configure scripts should probably use `pkg-config` instead. That also more straightforward for cross compilation.

Do we really need this? It seems that we'd impose the cost of this questionable solution on all Nixpkgs users, by imposing the complexity of this solution on all packages.
