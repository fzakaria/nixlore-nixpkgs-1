From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.derivationOf: init
Date: Fri, 26 Jan 2024 12:12:52 +0000
Message-ID: <281536.c1911977314@nixpkgs.nixlore.dev>
In-Reply-To: <281536@nixpkgs.nixlore.dev>
References: <281536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281536#issuecomment-1911977314
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about the idea of not just returning the derivation path though?

It would require parsing the drv, which I would prefer to be a separate operation. `import` can already do that, but doesn't return a ton of info, except outputs.
What we should definitely not do is try to return a package attrset, because that's not possible without loss and lead to surprising behavior. _Derivations are only an implementation detail of package output attributes._ In the Nix language, you should never have to care about derivations, except when creating them. _Using_ them is all about the paths that come from the output. The derivation really doesn't matter at that point.
