From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make parent dir available in fileset.fileFilter
Date: Wed, 24 Apr 2024 00:16:53 +0000
Message-ID: <306371.c2073695328@nixpkgs.nixlore.dev>
In-Reply-To: <306371@nixpkgs.nixlore.dev>
References: <306371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306371#issuecomment-2073695328
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re: performance, it seems like passing the path unaltered (as I do in this PR) is close to zero cost for any use cases that don't do anything with `dir`. The benchmarks seem to confirm this.

This would be problematic because it would allow filesets to depend on the absolute location of the local directory. It's a very intentional design choice to make sure this cannot happen to avoid problems relating to that. This would be good to add to the [design goals](https://github.com/NixOS/nixpkgs/blob/master/lib/fileset/README.md#goals) of the library.

So we cannot pass absolute paths because of that, but relative paths would be fine (even if they're a bit slower). Efficiency by itself is notably not a design goal of the library :)
