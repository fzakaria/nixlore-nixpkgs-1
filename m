From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: remove references also in CA-derivations
Date: Mon, 25 Nov 2024 06:06:43 +0000
Message-ID: <354451.c2496941647@nixpkgs.nixlore.dev>
In-Reply-To: <354451@nixpkgs.nixlore.dev>
References: <354451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354451#issuecomment-2496941647
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t really understand the patch. Why do we need to remove references here?


Because with ca derivations enabled by default, there is this reference which isn't removed


> Also, we should not propagate the `jdk-bootstrap` vs. `jdk-bootstrap'` error here. `disallowedReferences` should just be fixed.

This is a bit above my knowledge. I did take a look there and am not that confident to change that. There seems to be only a few derivations which need that reference removed by hand (see the linked issue or #297466) and without this fix, `openjdk` will fail for everyone trying ca derivations for their config
