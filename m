From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: fix build, move to by-name
Date: Mon, 24 Jun 2024 18:30:18 +0000
Message-ID: <321236.c2187167146@nixpkgs.nixlore.dev>
In-Reply-To: <321236@nixpkgs.nixlore.dev>
References: <321236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321236#issuecomment-2187167146
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this explain also [logseq/logseq#10851](https://github.com/logseq/logseq/issues/10851) :

> Error: The module '/nix/store/qiv0cgr5l5cl5j8x0wxl267519b2zw3v-logseq-0.10.9/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
> was compiled against a different Node.js version using
> NODE_MODULE_VERSION 118. This version of Node.js requires
> NODE_MODULE_VERSION 119.

I don't use `logseq`. So I haven't encountered this problem myself. But you can test to pin `nodejs` to 18:

~~At nixpkgs, change:~~

![image](https://github.com/NixOS/nixpkgs/assets/5861043/ef4963b3-cb93-464c-987a-bb958e8eae55)

Then test it. If it works, feel free to propose a PR pinning nodejs to 18. And explain the reasoning at `nodejs` parameter at `logseq` package file.

**Update: This answer is invalid.**
