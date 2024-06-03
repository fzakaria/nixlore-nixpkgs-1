From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ociTools.buildContainer erroring with "path [foo] is not in the Nix store"
Date: Mon, 03 Jun 2024 11:43:04 +0000
Message-ID: <316652.c2144982304@nixpkgs.nixlore.dev>
In-Reply-To: <316652@nixpkgs.nixlore.dev>
References: <316652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316652#issuecomment-2144982304
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it's due to the writeReferencesToFile -> writeClosure change in https://github.com/NixOS/nixpkgs/commit/e9fd4389d2cc2289150d067623c908870ee556e3 .

I'm sorry for any trouble the change might cause. I was the author of this change. The corresponding PR is #178717.

> writeReferencesToFile takes a graph:

It took me quite some time to understand when working on the writeReferencesToFile -> writeClosure refactoring. To simplify things, `writeClosure` utilizes the new, JSON-based `exportReferencesGraph` interface when specifying `__structuredAttrs = true`. Here is the discussion thread: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1518978226
